From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating deis to teamhephy's fork
Date: Wed, 13 Feb 2019 14:54:33 +0000
Message-ID: <55709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55709
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The original [deis](https://github.com/deis/deis) project has been in end-of-life status since January 2017 (1.13.4). This is the version that is currently packaged in nixpkgs. However, the torch was passed to a group called [teamhephy](https://github.com/teamhephy/workflow), and they have continued the project into 2.XX.X. 

I want to have the tool up-to-date, but I'm not sure whether to create a new package (called "deis-hephy" or something) or to update the existing deis package. It's supposedly not substantially changed from the original, and shouldn't be breaking, but since it's an "end-of-life" thing I'm hesitant to do that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55709
