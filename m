From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl advertises options it doesn't implement
Date: Tue, 07 Aug 2018 10:17:12 +0000
Message-ID: <44595.c411007915@nixpkgs.nixlore.dev>
In-Reply-To: <44595@nixpkgs.nixlore.dev>
References: <44595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44595#issuecomment-411007915
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are different use cases for different implementations of `--help`. My main concern is how it works by default on a released version of NixOS, which has been addressed here.

I would probably have the --help display (this feature is not implemented on this version of the software use --<flag> to enable it when compiling, which in the case of NixOS would display a nix expression to enable it).

Conclusion, I am closing this.
