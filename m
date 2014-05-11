From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcgiwrap: new package, useful for e.g. running nagios with nginx
Date: Sun, 11 May 2014 13:31:36 +0000
Message-ID: <2614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2614
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple server for running CGI applications over FastCGI.
If is particularly useful for services that run cgi scripts, like nagios. In fact, this package makes it possible to run nagios with nginx.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2614
base-commit: c202f6b09d48de31587525e1350201548935f9e9
