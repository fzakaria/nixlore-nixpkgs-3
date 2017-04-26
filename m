From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add a "hardened" profile
Date: Wed, 26 Apr 2017 05:40:32 +0000
Message-ID: <24680.c297243479@nixpkgs.nixlore.dev>
In-Reply-To: <24680@nixpkgs.nixlore.dev>
References: <24680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24680#issuecomment-297243479
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin what I had in mind was to simply condition on `config.security.grsecurity.enable` as necessary :)
