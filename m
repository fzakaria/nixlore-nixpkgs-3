From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp doesn't build on Darwin
Date: Wed, 30 Nov 2016 09:12:50 +0000
Message-ID: <20062.c263821486@nixpkgs.nixlore.dev>
In-Reply-To: <20062@nixpkgs.nixlore.dev>
References: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062#issuecomment-263821486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, is it possible that there was a problem with the build slave rather than the clisp package?

Apart from Hydra, two people above reported it won't build. It might be an elusive problem that doesn't happen for everyone, but Hydra can reproduce the failure pretty reliably: https://hydra.nixos.org/job/nixpkgs/trunk/clisp.x86_64-darwin/all
