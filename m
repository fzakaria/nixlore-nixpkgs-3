From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module does not request certificate afte rebuild
Date: Wed, 26 Feb 2020 15:24:58 +0000
Message-ID: <81069.c591482977@nixpkgs.nixlore.dev>
In-Reply-To: <81069@nixpkgs.nixlore.dev>
References: <81069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81069#issuecomment-591482977
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil thanks for clarifying that. I think I was mistaking the `simp_le` implementation which did attempt to renew every time it was called, if I recall correctly :thinking:
