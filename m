From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 20:24:16 +0000
Message-ID: <32602.c351182930@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351182930
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu if its just an application, and we're not interested in the modules, then no, then its not the correct way to pull it into `python-packages.nix`. But it is a pragmatic way to get your tests working ;-)

The correct way, but out of scope here, is to make sure Python applications don't show their `site-packages` to the hook.
