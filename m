From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Package is supported everywhere
Date: Tue, 07 Aug 2018 19:12:45 +0000
Message-ID: <44627.c411169255@nixpkgs.nixlore.dev>
In-Reply-To: <44627@nixpkgs.nixlore.dev>
References: <44627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44627#issuecomment-411169255
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you might misunderstand the platform definitions:
`platforms.unix` means unix-like platforms, this includes `platfoms.linux` and darwin.
Hydra already builds `sieve-connect` for linux and darwin.
So this change doesn't make sense unless you mean to support exotic platforms like windows :smile:
