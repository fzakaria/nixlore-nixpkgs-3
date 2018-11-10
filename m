From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] deepin: add update script and update some packages
Date: Sat, 10 Nov 2018 10:53:14 +0000
Message-ID: <49499.c437575416@nixpkgs.nixlore.dev>
In-Reply-To: <49499@nixpkgs.nixlore.dev>
References: <49499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49499#issuecomment-437575416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The polkit agent still fails to build and as a result also deepin.dpa-ext-gnomekeyring.
Is this a known issue? [nix log nixpkgs.deepin.dde-polkit-agent](https://gist.github.com/1601a9e72e9c86ec7273f3a2afeafd75)
