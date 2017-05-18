From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Questions / issues about cross-compiling
Date: Thu, 18 May 2017 15:44:21 +0000
Message-ID: <15461.c302445149@nixpkgs.nixlore.dev>
In-Reply-To: <15461@nixpkgs.nixlore.dev>
References: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-302445149
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1: Do `hostPlatform != buildPlatform` or similar.

3: I absolutely agree and that attribute is ~~on its way out~~ **edit** now gone.  `hostPlatform != buildPlatform` is more correct and more clear.

4: Cross derivations are now the default so this issue is fixed.

That just leaves 2. I didn't think we automatically passed `--build` and the moment, just `--host`. I'll hopefully be cleaning up that soon.
