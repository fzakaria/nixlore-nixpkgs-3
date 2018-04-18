From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus not found by fontconfig in 18.03
Date: Wed, 18 Apr 2018 05:11:53 +0000
Message-ID: <38017.c382263910@nixpkgs.nixlore.dev>
In-Reply-To: <38017@nixpkgs.nixlore.dev>
References: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017#issuecomment-382263910
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith The issue actually reproduces for me after some time -- something in the `cache/fontconfig` folder is being recreated.
