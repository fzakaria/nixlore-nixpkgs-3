From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 18 Aug 2019 16:19:06 +0000
Message-ID: <63720.c522335173@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-522335173
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason @NekomimiScience and I held off on suggesting that `nixpkgs` merge the current upstream kernel is because it wasn't possible to address more than 1G of memory on aarch64 (which, in our opinion, was an indication that it probably wasn't merge ready). @tkerber, am I reading the previous comments right in that this is no longer a problem, or is it still not possible to use more than 1G?
