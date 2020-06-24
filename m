From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Wed, 24 Jun 2020 12:55:57 +0000
Message-ID: <88533.c648802406@nixpkgs.nixlore.dev>
In-Reply-To: <88533@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#issuecomment-648802406
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AluisioASG could you point me to the documentation of the `--jCmd` flag?

@asymmetric There isn't AFAIK, Iosevka's build system (verda) doesn't even have a source code link. I had to download the package from NPM and look around for a way to control the number of jobs (it defaults to the number of cores in the system and was overwhelming my VM).
