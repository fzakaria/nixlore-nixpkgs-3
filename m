From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Tue, 20 Aug 2019 16:57:02 +0000
Message-ID: <43680.c523103138@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-523103138
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdanekrh, this doesn't seem to work for me. Although I put omnisharp.json file in my project root directory and used the path for my mono installation `/nix/store/2acc44zvbm4j9dbw2l302sqp8mramda1-mono-5.20.1.27/lib/mono/xbuild` instead, I got exactly the same error message.

So it seems that omnisharp is not picking up on the config file.
