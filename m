From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: add pmount programs module
Date: Sun, 02 Dec 2018 22:00:47 +0000
Message-ID: <51406.c443546260@nixpkgs.nixlore.dev>
In-Reply-To: <51406@nixpkgs.nixlore.dev>
References: <51406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51406#issuecomment-443546260
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point, but without the security wrapper, pmount wouldn't work correctly. So either way, the documentation should clearly state, that such a wrapper is mandatory.

I didn't know udiskctl, will check it out!
