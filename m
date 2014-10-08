From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policy on separators in file names in nixpkgs
Date: Wed, 08 Oct 2014 16:42:33 +0000
Message-ID: <4427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4427
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is separate issue for my question in #4145. While looking through various parts of nixpkgs, I've noticed that in some places variables in shell are not quoted (which would break when working with spaces, '\n's and stuff) and somewhere they are. I've never seen an explicit statement on whether nixpkgs should support files with spaces in libraries and other places. So, what's our position on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4427
