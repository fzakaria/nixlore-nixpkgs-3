From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Thu, 11 Oct 2018 13:01:33 +0000
Message-ID: <47631.c428946160@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-428946160
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure to also change the directory from `pkgs/applications/audio/cozy-audiobooks` -> `pkgs/applications/audio/cozy`.
> 
> Also the attribute name in the commit message.

I followed the archlinux packaging naming ( https://aur.archlinux.org/packages/cozy-audiobooks/ ), also there is a python package called `cozy` in `./pkgs/development/python-modules/cozy/` and having audiobooks in the name makes clear what is about listening to audiobooks and what is about synthesizer.
i will change the name in the commit though.
