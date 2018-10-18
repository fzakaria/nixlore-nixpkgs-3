From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Thu, 18 Oct 2018 16:35:43 +0000
Message-ID: <48158.c431077791@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-431077791
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `cudaSupport = true` in my `~/.config/nixpkgs/config.nix` - can you see if you see if it works for you then? If yes, I think there is some other package that `pytorchWithCuda` needs with cuda enabled but it doesn't correctly depend on.
