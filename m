From: "andrewthad" <andrewthad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elasticsearch-2.4.4 Does Not Load
Date: Wed, 08 Feb 2017 17:46:26 +0000
Message-ID: <22565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22565
X-GitHub-Login: andrewthad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Elasticsearch 2.4.4 does not load correctly. I believe that the java class path may be messed up. However, I'm not very experienced at deploying java applications. I have installed the older elasticsearch 1.7.2 with nix and it appears to run fine.

### Steps to reproduce

Run the following commands:

    $ nix-env -i elasticsearch-2.4.4
    $ export ES_HOME="/some/data/dir/"
    $ elasticsearch
    Error: Could not find or load main class org.elasticsearch.bootstrap.Elasticsearch

## Technical details

* System: Ubuntu 16.04.1 LTS
* Nix version: 1.11.6
* Nixpkgs version: "17.03pre100516.01ca916"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22565
