From: "jskrzypek" <jskrzypek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to disable binary cache
Date: Sat, 24 Oct 2020 18:06:36 +0000
Message-ID: <20542.c716032806@nixpkgs.nixlore.dev>
In-Reply-To: <20542@nixpkgs.nixlore.dev>
References: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542#issuecomment-716032806
X-GitHub-Login: jskrzypek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a notice for future visitors, at some point the option mentioned above was deprecated, and now `man nix.conf` gives this:
```
       build-use-substitutes
           Deprecated: build-use-substitutes is now an alias to substitute.
```
Which means that `--option build-use-substitutes false` will likely work, but you can pass `--option substitute false` as well
