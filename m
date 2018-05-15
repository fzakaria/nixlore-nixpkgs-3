From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Tue, 15 May 2018 08:54:38 +0000
Message-ID: <40470.c389093940@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389093940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All packages in python that do not take `libnl` from `pkgs.` can potentially inherit the wrong package.
