From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Tue, 24 Feb 2015 15:56:35 +0000
Message-ID: <6481.c75783114@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-75783114
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. https://github.com/NixOS/nixpkgs/commit/16cf3ee9da57738899859a9031ba276061a7999f might have fixed that since `nixos-install` was used to provision when error occurred.

I take it `nixos-install` doesn't handle mounts before the installation is done?
