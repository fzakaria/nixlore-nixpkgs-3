From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser crashes opening about:support and shows "Gah! tab crashed" (nixos-20.03)
Date: Mon, 04 May 2020 13:29:22 +0000
Message-ID: <86356.c623464324@nixpkgs.nixlore.dev>
In-Reply-To: <86356@nixpkgs.nixlore.dev>
References: <86356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86356#issuecomment-623464324
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try with override `useHardenedMalloc = false`?
