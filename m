From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Wed, 28 Sep 2016 17:27:20 +0000
Message-ID: <19045.c250237380@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-250237380
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that would be interesting is separating mass-darwin-rebuild from mass-rebuild, since the different stdenvs often include different components. So changing python doesn't cause a mass linux rebuild but it does cause a mass darwin rebuild, because the llvm build process depends on python and our toolchain is llvm-based.

Either way, eager 👍 from me.
