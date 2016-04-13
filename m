From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 13 Apr 2016 05:58:49 +0000
Message-ID: <14634.c209240746@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209240746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berdario can you give a specific revision/commit of the nixpkgs repo?
It builds fine with a14decf65557ac83f0b02ef8b911b3e1f29c097b

By the way, why are you installing tornado to your profile? If you want to test a package I recommend you use `nix-shell -p python35Packages.tornado --pure`
