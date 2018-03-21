From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declaratively running a docker image
Date: Wed, 21 Mar 2018 11:52:47 +0000
Message-ID: <37553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37553
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It's not really clear to me what the workflow is for running a docker image like for example hosted on ECR. Does one need to run a systemd unit to make this work? Or is there a module where you can just input declaratively what should be running and that's it? 

## Technical details
NixOS 17.09, but willing to upgrade to 18.03, if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37553
