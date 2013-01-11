From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: propagate pth loader but do not put it into the generated pth file
Date: Fri, 11 Jan 2013 07:56:09 +0000
Message-ID: <257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to propagate the pth loader so packages using us process our pth files, but it makes no sense to have the pth loader itself in a pth file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257
