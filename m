From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Thu, 03 Jul 2014 15:31:10 +0000
Message-ID: <2582.c47945165@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-47945165
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed a lot of things and added support for loading user modules, znc module packages and extraZncConf. Here is commit https://github.com/offlinehacker/nixpkgs/commit/e33c52bbfd9f7c3ce4181421bd2a7e24fbe8aa02

I have also set default dataDir to `/var/lib/znc`, because it is the standard default path for module data. Also you can only activate one instance of module per system, but znc has support for users, so it's not really a problem. I'm not saying we don't need support for user modules, i'm just saying it's not there yet.
