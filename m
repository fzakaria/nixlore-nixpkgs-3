From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywbem: 0.10.0 -> 0.12.6
Date: Tue, 04 Dec 2018 15:40:40 +0000
Message-ID: <51253.c444145302@nixpkgs.nixlore.dev>
In-Reply-To: <51253@nixpkgs.nixlore.dev>
References: <51253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51253#issuecomment-444145302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it tries to import `$out/bin/wbemcli` which is already a shell script at this point and not a python module.
