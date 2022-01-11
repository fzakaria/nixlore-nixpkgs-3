From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RMariaDB fails to build
Date: Tue, 11 Jan 2022 20:22:39 +0000
Message-ID: <62412.c1010330509@nixpkgs.nixlore.dev>
In-Reply-To: <62412@nixpkgs.nixlore.dev>
References: <62412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62412#issuecomment-1010330509
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RMariaDB probably still fails to build, as there's no fix in `r-modules/default.nix`. I just need to port my fix from 19.09 to master.
