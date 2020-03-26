From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos-container: use systemd-run instead of nsenter"
Date: Thu, 26 Mar 2020 15:56:55 +0000
Message-ID: <83392.c604512838@nixpkgs.nixlore.dev>
In-Reply-To: <83392@nixpkgs.nixlore.dev>
References: <83392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83392#issuecomment-604512838
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a PR for master with this as well? If we don't do that it's less likely it will be fixed. (I did read your header)
> 
> I would've opened a tracking issue to fix it properly. Or do you prefer a revert for master as well?

I'd actually say both since we should be using systemd-run eventually.
