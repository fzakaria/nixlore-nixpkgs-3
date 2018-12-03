From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Mon, 03 Dec 2018 22:43:06 +0000
Message-ID: <51338.c443898947@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-443898947
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if this would not delay my laptop/desktop bootup time, where I don't care about clock skew at all similar to: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-431648123
