From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia:Bump to 358.16
Date: Sat, 09 Jan 2016 19:10:17 +0000
Message-ID: <12272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12272
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, explicitly compiling UVM is no longer necessary. Some of the library versions changed to ~.1, thus the other build-script change.

I changed the download server because we don't all live in the US; I don't think the non-us-prefixed server is actually a different one, but it might be if nVidia ever fixes their distribution infrastructure. It'd also be nice if they'd support SSL; I downloaded the package from two locations in hopes of discovering any MITM. Of course there wasn't any.

I have no idea what that patch was supposed to do. Things seem to work without it. Let me know if that makes sense, and I'll remove it instead of just commenting it out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12272
base-commit: 26a6b4b58d64963e0bf73410beb641316bb7b8d6
