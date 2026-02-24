CREATE TABLE Deployment (
    DeploymentID INT AUTO_INCREMENT PRIMARY KEY,
    ServerID INT NOT NULL,
    ServiceID INT NOT NULL,
    deployment_date DATETIME NOT NULL,
    status ENUM(
        'Installed',
        'Started',
        'Running',
        'Stopped',
        'Failed'
    ) NOT NULL,

    FOREIGN KEY (ServerID) REFERENCES Server(ServerID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID)
);
