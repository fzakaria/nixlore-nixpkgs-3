From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cleantmp service
Date: Tue, 11 Oct 2016 21:29:37 +0000
Message-ID: <19463.c253052456@nixpkgs.nixlore.dev>
In-Reply-To: <19463@nixpkgs.nixlore.dev>
References: <19463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19463#issuecomment-253052456
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default is to do `D!` which means it'll be emptied out on boot (and only then), provided you have set `boot.cleanTmpDir`. See `man tmpfiles.d` if you need something more flexible, it's quite malleable in my experience.
