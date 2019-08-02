From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache failover stalls when DNS lookup fails (while using 'nix-env -i' to install software)
Date: Fri, 02 Aug 2019 07:05:10 +0000
Message-ID: <65768.c517582455@nixpkgs.nixlore.dev>
In-Reply-To: <65768@nixpkgs.nixlore.dev>
References: <65768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65768#issuecomment-517582455
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a user often victim of this case, I think it's worth fixing. The nearest entrypoint I can give you is https://github.com/NixOS/nix/tree/master/src xD
