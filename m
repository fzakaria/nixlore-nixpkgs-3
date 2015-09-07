From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: bundle != bundler
Date: Mon, 07 Sep 2015 13:15:11 +0000
Message-ID: <8619.c138295169@nixpkgs.nixlore.dev>
In-Reply-To: <8619@nixpkgs.nixlore.dev>
References: <8619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8619#issuecomment-138295169
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer can you run `ls -la "$(which bundler)"` and `ls -la "$(which bundle)"` to find out to which packages they belong to ? (if it's not too late)
