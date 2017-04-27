From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add piwik package and service
Date: Thu, 27 Apr 2017 14:11:45 +0000
Message-ID: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm working on a piwik package for Nix and service for NixOS . I turns out it's not trivial to split state files from the other parts of piwik, so it's taking time. I asked piwik devs for help, see https://github.com/piwik/piwik/issues/11654 .

My current progress with the package can be viewed here:
https://github.com/florianjacob/nixpkgs/tree/piwik-package

This is mainly for others to see to avoid duplicate work or to join my efforts. I'll create a pull request as soon as I was able to resolve the problems.


**UPDATE:** Pull Request at #26073

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25266
