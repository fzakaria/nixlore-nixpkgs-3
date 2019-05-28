From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Allow passing packages to add to PATH
Date: Tue, 28 May 2019 06:34:01 +0000
Message-ID: <61999.c496383552@nixpkgs.nixlore.dev>
In-Reply-To: <61999@nixpkgs.nixlore.dev>
References: <61999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61999#issuecomment-496383552
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing so you wouldn't need `extraPackages` anymore as you could just `--prefix PATH`. Could you update the PR ?
