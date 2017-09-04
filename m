From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Mon, 04 Sep 2017 20:59:54 +0000
Message-ID: <22496.c327027531@nixpkgs.nixlore.dev>
In-Reply-To: <22496@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#issuecomment-327027531
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ltavard: Could you squash your changes to a single `cdo: init at 1.7.2` commit? I think this is pretty clean now and we should get this merged. (I wanna use it! ;-) )
@joachifm: Is there anything more that you think should be done before we can merge it?
One more thing: Just did a quick compilation test and it should work on macOS too:
```
platforms = with stdenv.lib.platforms; linux ++ darwin;
```
