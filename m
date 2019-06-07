From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: 1.99.1 -> 2.6.2
Date: Fri, 07 Jun 2019 13:34:03 +0000
Message-ID: <55171.c499886536@nixpkgs.nixlore.dev>
In-Reply-To: <55171@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171#issuecomment-499886536
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens
Try `fortune -f [<all> | path to your local file or dir]`. This will print which files can be found.

If it is failed, you may try `strfile <path to your local file>` which I must do for my local files on both nixos and macos.

I can run fortune on NixOS and macOS with LOCFORDIR.
