FROM cypress/included:13.6.0

ENV CYPRESS_INSTALL_BINARY=0

WORKDIR /usr/local/app

COPY . ./

RUN npm ci

CMD ["--browser", "firefox", "--config-file", "cypress.qauto.config.js", "--spec", "cypress/e2e/garage.cy.js"]
