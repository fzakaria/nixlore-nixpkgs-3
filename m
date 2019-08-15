From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Thu, 15 Aug 2019 02:06:21 +0000
Message-ID: <66596.c521486859@nixpkgs.nixlore.dev>
In-Reply-To: <66596@nixpkgs.nixlore.dev>
References: <66596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596#issuecomment-521486859
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thank you for doing all this! Let's see how borg responds; in particular, `-DSERIALIZE_CHIPDB=OFF` for NextPNR may not be appropriate for the Hydra builders in the long run if it uses *too* much memory, so we might have to remove it (should that happen - we'll cross that bridge when we get to it.)
