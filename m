From: "alpmestan" <alpmestan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Jami desktop client
Date: Mon, 03 Aug 2020 18:17:22 +0000
Message-ID: <83411.c668169643@nixpkgs.nixlore.dev>
In-Reply-To: <83411@nixpkgs.nixlore.dev>
References: <83411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83411#issuecomment-668169643
X-GitHub-Login: alpmestan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

@nschoe and I looked into packaging up Jami a few months ago and went as far as being able to run the daemon and GUI client. We could create an account, exchange messages, but `dring` would crash pretty easily (could be when one of us started typing, when we tried to make a call, etc). So obviously this is not perfect. But we did spend a whoooole lot of time scanning Jami's build system, so perhaps you'll find the Nix code we had useful?

Anyway, here's what we had: https://github.com/alpmestan/jami.nix
