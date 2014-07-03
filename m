From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Thu, 03 Jul 2014 16:00:18 +0000
Message-ID: <2582.c47949086@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-47949086
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work on adding support for specifying ZNC modules! Beautiful additions.
On Jul 3, 2014 10:31 AM, "Jaka Hudoklin" notifications@github.com wrote:

> I have fixed a lot of things and added support for loading user modules,
> znc module packages and extraZncConf. Here is commit offlinehacker@e33c52b
> https://github.com/offlinehacker/nixpkgs/commit/e33c52bbfd9f7c3ce4181421bd2a7e24fbe8aa02
> 
> I have also set default dataDir to /var/lib/znc, because it is the
> standard default path for module data. Also you can only activate one
> instance of module per system, but znc has support for users, so it's not
> really a problem. I'm not saying we don't need support for user modules,
> i'm just saying it's not there yet.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-47945165.
