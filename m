From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set RTC to local
Date: Sat, 22 Sep 2018 14:29:50 +0000
Message-ID: <47165.c423748019@nixpkgs.nixlore.dev>
In-Reply-To: <47165@nixpkgs.nixlore.dev>
References: <47165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47165#issuecomment-423748019
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I saw the module for it, saw that `hardwareClockInLocalTime` wasn't used anywhere, `rg`d the nixpkgs tree, didn't see anything super evident, and I guess I was wrong. Thanks!
