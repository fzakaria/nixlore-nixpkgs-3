From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 28 Aug 2019 04:20:05 +0000
Message-ID: <67187.c525577745@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-525577745
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if you do this atm, its still using the old 1.5.1 code.

On 28 August 2019 01:29:33 GMT+10:00, Jon <notifications@github.com> wrote:
>@tdenniston if you want to experiment locally, you can follow these
>steps:
>
>- install nixpkgs: https://nixos.org/nix/download.html
>- then do:
>```
>git clone git@github.com:NixOS/nixpkgs.git
>cd nixpkgs
>git fetch pull/67187/head:tiledb   # fetch this PR and assign it to the
>branch  tiledb
>git checkout tiledb
>nix-build -A tiledb
>```
>nixpkgs will pull down or build all of your dependencies, then attempt
>to build the tiledb package.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-525354950

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
