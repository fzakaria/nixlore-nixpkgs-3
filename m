From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] teamspeak_client security update for release branch/es
Date: Tue, 13 Oct 2015 23:55:57 +0000
Message-ID: <10383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10383
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Important security update for teamspeak_client. Fixes a bug which allows remote access to the local filesystem via the teamspeak client (see [forum thread](http://forum.teamspeak.com/showthread.php/120755-SECURITY-UPDATE-TeamSpeak-3-Client-3-0-18-1-is-Available)).

While building/testing this, I found that qt 5.5 is not built on hydra for this branch, which is required for the teamspeak client update. My understanding is that hydra will start building it as it builds teamspeak.

Note: I am the maintainer for this package.

These could also be pushed to release-14.12, I forget the policy for updating old stable branches.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10383
base-commit: 8b8697993eb02e511e3ae142efd242acd9bd2925
