From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid kernel sources reference in a kernel module closure
Date: Thu, 18 Jan 2018 12:23:27 +0000
Message-ID: <34006.c358631063@nixpkgs.nixlore.dev>
In-Reply-To: <34006@nixpkgs.nixlore.dev>
References: <34006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34006#issuecomment-358631063
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well you need to debug why your module binary contains a string that refers to `pkgs.linuxPackages.kernel.dev`.
