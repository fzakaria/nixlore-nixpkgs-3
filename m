From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Fri, 29 Mar 2019 19:02:17 +0000
Message-ID: <57957.c478114074@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-478114074
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think the `env -i …` invocation I provided is the optimal environment for test.

I am a bit lost: if you use that kind of `env` , with and without `-i`, from your normal user and from a fresh one — how GUI behaves? Your table seems to be just about `$LANG` without `$LOCALE_ARCHIVE`, and I think Nix-packaged `glibc` more or less requires the latter variable.
