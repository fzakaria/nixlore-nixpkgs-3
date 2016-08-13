From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shield users against Spotify origin changes.
Date: Sat, 13 Aug 2016 11:01:52 +0000
Message-ID: <17711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17711
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So it appears that Spotify regularly update their app and remove old versions from the origin, which causes havoc if you try to install it at the wrong time. It appears to be getting updated regularly even in the 16.03 branch, but as of my typing this it's 9 days old and the file has already disappeared from the origin.
## Steps to reproduce

Install Spotify a week or so after the derivation has been updated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17711
