From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Mon, 28 May 2018 18:13:58 +0000
Message-ID: <41099.c392581183@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392581183
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Why does dmd 2.079.0 build on hydra currently then?
AFAIK hydra always builds with sandboxing enabled so it shouldn't build there too.
See https://hydra.nixos.org/build/74739400 for example.
Is it a problem with the versions used on the system? To me it seems machine specific for now.
