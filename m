From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:41:38 +0000
Message-ID: <85542.r396001625@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#pullrequestreview-396001625
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very nice! Great work! :+1: 


I've attempted this once before but ran into issue building the first "real" rustc with mrustc.

I left a few comments on parts that did stick out to me. We are likely also going to have the whole bootstrap story around rustc. It is a fairly  long bootstrap chain. Probably hours on modern computers. That being said: we totally should bootstrap more stuff without needing external binaries.

If we give this a bit more polishing this could probably go in.
