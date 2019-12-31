From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Tue, 31 Dec 2019 15:31:09 +0000
Message-ID: <74927.c569946089@nixpkgs.nixlore.dev>
In-Reply-To: <74927@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#issuecomment-569946089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I had to switch to rust nightly in my fork so.
> 
> Do we actually need nightly features or is it sufficient to set `RUSTC_BOOTSTRAP`?

Ah. This might be the problem.
