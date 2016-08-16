From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Tue, 16 Aug 2016 22:57:46 +0000
Message-ID: <4004.c240265140@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-240265140
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0001 There is one reason that you might want to still preserve the old ability to provide `ssh-config-file` via the `NIX_PATH` which is that it's the only way that seems to reliably work with Hydra (since Hydra seems to only let you configure the `NIX_PATH` when customizing an expression to build)
