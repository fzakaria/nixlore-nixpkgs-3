From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoconf 2.69 doesn't cross compile
Date: Wed, 21 Nov 2018 15:58:36 +0000
Message-ID: <50872.c440717652@nixpkgs.nixlore.dev>
In-Reply-To: <50872@nixpkgs.nixlore.dev>
References: <50872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50872#issuecomment-440717652
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @vcunat, 

Thats very likely, it might not work on the target when I move it.
How do you compare the ramifications of depsBuildBuild and propagatedNativeBuildInputs in this case, any insights?

ps: automake 1.16.x has the very same issue, unsurprisingly.
