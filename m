From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks update
Date: Sat, 06 Apr 2019 14:08:48 +0000
Message-ID: <57010.c480506992@nixpkgs.nixlore.dev>
In-Reply-To: <57010@nixpkgs.nixlore.dev>
References: <57010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57010#issuecomment-480506992
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fine with me, might be for the best as the doc about the new infra was not merged yet.
I will try to improve the lua infrastructure week end, with converting the pkgs/applications/science/machine-learning/torch/torch-distro.nix and applying some advice from luarocks creators to split build and install phases. This should solve some problems on darwin.
