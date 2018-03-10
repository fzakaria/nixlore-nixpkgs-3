From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran fails to build
Date: Sat, 10 Mar 2018 13:40:48 +0000
Message-ID: <36754.c372030771@nixpkgs.nixlore.dev>
In-Reply-To: <36754@nixpkgs.nixlore.dev>
References: <36754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36754#issuecomment-372030771
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra datapoint, I was able to build it just fine.

But...I've seen this before, when I was building Nix with a custom store location and the required sandbox paths were incorrect/missing. Could it be that 32-bit paths should be added (for bash/gcc)?
