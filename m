From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hostname is broken
Date: Wed, 20 Nov 2013 10:06:17 +0000
Message-ID: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to look into this more, but one of the most recent updates (builds since ac6bc8c990ac8298abd010ed262769bf09616185) broke my hostname lookup.

$ `hostname`
wl
$ `hostname -a`
hostname: Unknown host
$ `hostname -s`
hostname: Unknown host

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1248
