From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build for toolchains for CloudABI / WASI
Date: Thu, 11 Apr 2019 17:03:47 +0000
Message-ID: <59285.c482202732@nixpkgs.nixlore.dev>
In-Reply-To: <59285@nixpkgs.nixlore.dev>
References: <59285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59285#issuecomment-482202732
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> best done via an RFC

I'm hoping we end up, per https://github.com/NixOS/rfcs/pull/31#issuecomment-466023755, doing just 1 RFC to establish the criteria for supporting any platform.

> suggests that the overhead in supporting this platform would be considerable.

Yes it will be, which is why I suggest treat it like an embedded platform and make no effort to build packages *on* that platform, just tools *for* that platform.

Hopefully that RFC, in pivoting to define the criteria for supporting platforms, defines the "embedded platform level of support" precisely.
