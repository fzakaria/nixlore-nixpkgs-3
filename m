From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nssModules: include correct systemd output
Date: Thu, 15 Dec 2016 16:42:47 +0000
Message-ID: <21175.c267376655@nixpkgs.nixlore.dev>
In-Reply-To: <21175@nixpkgs.nixlore.dev>
References: <21175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21175#issuecomment-267376655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it used systemd-lib before, which only includes libudev and libsystemd. You can see the difference by using: systemctl cat nscd
