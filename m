From: "Saizan" <Saizan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 07:56:59 +0000
Message-ID: <76994.c630652554@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#issuecomment-630652554
X-GitHub-Login: Saizan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can test it with `ghc -e "print System.IO.localeEncoding"`.

However `make all` is currently doing testing, it's not something useful for "installation"
