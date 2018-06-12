From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Tue, 12 Jun 2018 14:31:07 +0000
Message-ID: <39665.c396610877@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-396610877
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. As I am a nixos newbie it may just be that I don't fully understand the notion of fixedOutput packages. Looking through the sources for the package manager it seems the build environment will only allow networking when the output is a fixedOutputHash one. However, that does seem like it would mean the package cannot be built everywhere as the binary won't have the same hash...
