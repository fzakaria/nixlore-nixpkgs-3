From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb auto-load safe-path should include ${pkgs.gcc}
Date: Sat, 23 Jul 2016 21:11:49 +0000
Message-ID: <10427.c234740732@nixpkgs.nixlore.dev>
In-Reply-To: <10427@nixpkgs.nixlore.dev>
References: <10427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10427#issuecomment-234740732
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch yes, at least back when I was using it; but only when you use the exact `gcc` version from `all-packages`. It would be nicer to add all `build-inputs` like discussed in https://github.com/NixOS/nixpkgs/pull/11139#issuecomment-160237914. 
There also seems to be a conflict currently, I'll look into this tomorrow (is issue still there with recent nixpkgs, does this patch still resolves it?)
