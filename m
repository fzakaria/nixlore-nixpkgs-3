From: "awjamison" <awjamison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vnstat fails to start on unstable
Date: Tue, 01 Nov 2016 01:16:49 +0000
Message-ID: <20042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20042
X-GitHub-Login: awjamison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

> Error: Unable to open database directory "/var/lib/vnstat": No such file or directory
The vnStat daemon should have created this directory when started.
Check that it is is configured and running. See also "man vnstatd".

Looks like the database wasn't created.

### Steps to reproduce
Install vnstat
`$ vnstat`


## Technical details
* System: 17.03pre94121.210b3b3 (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre94694.fa4167c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20042
