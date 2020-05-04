From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser crashes opening about:support and shows "Gah! tab crashed" (nixos-20.03)
Date: Mon, 04 May 2020 17:21:48 +0000
Message-ID: <86356.c623595025@nixpkgs.nixlore.dev>
In-Reply-To: <86356@nixpkgs.nixlore.dev>
References: <86356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86356#issuecomment-623595025
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be triggered by a missing or mismatched library?
I also only started noticing this after enabling pulseaudio system-wide. If this helps diagnosing the issue...
