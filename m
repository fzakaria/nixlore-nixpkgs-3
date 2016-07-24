From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 19:01:55 +0000
Message-ID: <17170.c234795288@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234795288
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra Sure, tell me the commandline calls I have to do! (As nix-shell is buggy right now I would `nix-shell -p dtach --run ...` or `nix-shell -p dtach --pure` to test this... or do you want me to `nix-env -iA nixos.dtach` it?)
