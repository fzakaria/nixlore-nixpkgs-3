From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.netdata: port to python
Date: Mon, 25 Nov 2019 09:02:15 +0000
Message-ID: <74078.c558057323@nixpkgs.nixlore.dev>
In-Reply-To: <74078@nixpkgs.nixlore.dev>
References: <74078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74078#issuecomment-558057323
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I think it's still a problem. Tried to debug manually with `nix-build netdata.nix -A driver` - this command worked just fine. Maybe it's *still* a quoting issue?
