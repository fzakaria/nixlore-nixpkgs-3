From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphite-related packages should move out of pythonPackages
Date: Sat, 28 Oct 2017 12:53:21 +0000
Message-ID: <30891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30891
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm cleaning up `pythonPackages` and noticed that some dependencies of some `graphite` dependencies (`txamqp`) are several years out of date.

Since graphite is not a library it should move out of `pythonPackages` into it's own package. 

cc @rickynils @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30891
