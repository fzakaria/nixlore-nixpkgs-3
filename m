From: "nierob" <nierob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Tue, 12 Aug 2025 07:35:07 +0000
Message-ID: <6481.c3178086600@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-3178086600
X-GitHub-Login: nierob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have experienced it too, I have set [neededForBoot](https://nixos.org/manual/nixos/stable/options#opt-fileSystems._name_.neededForBoot) to workaround it.
