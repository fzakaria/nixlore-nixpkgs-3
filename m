From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build tendermint in darwin
Date: Thu, 08 Aug 2019 10:41:09 +0000
Message-ID: <66307.c519466355@nixpkgs.nixlore.dev>
In-Reply-To: <66307@nixpkgs.nixlore.dev>
References: <66307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66307#issuecomment-519466355
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh you're right. It does work without sandboxing - I had just forgotten to restart the nix daemon.
