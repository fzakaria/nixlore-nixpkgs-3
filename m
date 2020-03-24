From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase,kbfs,keybase-gui: 5.3.0 -> 5.3.1
Date: Tue, 24 Mar 2020 11:31:26 +0000
Message-ID: <83011.c603186345@nixpkgs.nixlore.dev>
In-Reply-To: <83011@nixpkgs.nixlore.dev>
References: <83011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83011#issuecomment-603186345
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging based on ofborg build and feedback in #82930.

I cannot test the full usage of it on my NixOS machine because I don't have the daemon running from master;  `NIX_SKIP_KEYBASE_CHECKS=1 keybase-gui` starts a quite-blank GUI for me (but already did it for #82740 instead of crashing so that is probably not fully representative).
