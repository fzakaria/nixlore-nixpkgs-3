From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Mon, 23 Mar 2020 08:21:04 +0000
Message-ID: <82851.c602449496@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-602449496
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I thought it is a feature.

If it is, is there any documentation about this? At least the command line documentation of `switch-to-configuration` doesn't mention this at all, it gives the impression that the script itself takes care of everything.

>If switch-to-configuration will do nix-env -p ... it will breaks many things (nixops and similar software)

What exactly are the things that will  break there? (Not trying to be snarky, trying to figure out what's the best way for finxing this issue [if there's something to fix at all])
