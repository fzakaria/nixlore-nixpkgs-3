From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-built packages having issues running on fontconfig 2.13 distros
Date: Fri, 17 Jul 2020 19:16:13 +0000
Message-ID: <82983.c660292885@nixpkgs.nixlore.dev>
In-Reply-To: <82983@nixpkgs.nixlore.dev>
References: <82983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82983#issuecomment-660292885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last iteration of was just merged [yesterday](https://github.com/NixOS/nixpkgs/pull/91090#issuecomment-659298175), so next one will be opened soon. The `staging` branch is only used for accumulation so hydra should not build it, the checks run on https://hydra.nixos.org/jobset/nixpkgs/staging-next.
