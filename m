From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: Cannot load kernel modules
Date: Wed, 11 Oct 2017 14:35:33 +0000
Message-ID: <30316.c335831706@nixpkgs.nixlore.dev>
In-Reply-To: <30316@nixpkgs.nixlore.dev>
References: <30316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30316#issuecomment-335831706
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think I am closing in on the issue:
https://github.com/copperhead/linux-hardened/blob/4.13/arch/Kconfig#L476
