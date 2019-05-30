From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-pass: refactor add new optional dependency pass-otp
Date: Thu, 30 May 2019 08:57:06 +0000
Message-ID: <62218.c497258359@nixpkgs.nixlore.dev>
In-Reply-To: <62218@nixpkgs.nixlore.dev>
References: <62218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62218#issuecomment-497258359
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested locally :+1: 

According to `nix path-info -S` the closure size increased from `370.3M` to `370.7M` which is IMHO neglectable for an application geared to desktop use which isn't installed by default on every NixOS system.
