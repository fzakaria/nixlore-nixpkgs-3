From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Redshift add early startup option, rewrite to use toINI and add more options
Date: Wed, 20 Mar 2019 16:30:39 +0000
Message-ID: <57975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57975
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds an earlyStartup option, which allows to start redshift before the graphical interface is up.
While doing this, I realized that this can be done a lot simpler using toINI.

This is meant to solve #57961

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57975
base-commit: 5eb3edc8fb71267be2bbf64a951af3d93b8647e5
