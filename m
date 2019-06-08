From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package build input executables not in PATH in development mode shell
Date: Sat, 08 Jun 2019 09:27:02 +0000
Message-ID: <59257.c500110084@nixpkgs.nixlore.dev>
In-Reply-To: <59257@nixpkgs.nixlore.dev>
References: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-500110084
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we usually use one of buildInputs, nativeBuildInputs, propagatedBuildInputs or propagatedNativeBuildInputs?

On 7 June 2019 16:20:55 WET, Jaakko Luttinen <notifications@github.com> wrote:
>Using `depsBuildBuild` instead of `nativeBuildInputs` fixed that issue
>for me.
>
>--
>You are receiving this because you commented.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-499948994

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
