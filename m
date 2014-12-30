From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent kerberos changes do not work on Darwin
Date: Tue, 30 Dec 2014 19:41:44 +0000
Message-ID: <5512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5512
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In afeef240dce28f1de4c6d5a29ce5c23e562c53a4, the way that kerberos is referenced changed, and also several packages were changed to now build with kerberos support.  These changes break several deviations on Darwin, because neither heimdal nor krb5 builds there (at least, this is true on Yosemite).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5512
