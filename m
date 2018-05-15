From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Tue, 15 May 2018 09:06:51 +0000
Message-ID: <40470.c389097498@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389097498
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fontforge/gpgpme ? but those 2 have specifc targets for bindings. Anyway I
am now modifying the package.
Should I add python to outputs = [ "bin" "dev" "out" "man" "python" ];
inconditionally and/or remove the folder  when !withPython ?

2018-05-15 18:00 GMT+09:00 Jörg Thalheim <notifications@github.com>:

> Could you give an example? I have not found any example so far.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389095738>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOkMQbA_Pd_6DTRQw1Ijf4fabqS2oks5typk_gaJpZM4T9GgU>
> .
>
