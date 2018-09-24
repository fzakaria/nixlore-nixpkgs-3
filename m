From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs-1.44.4 fails to build under musl
Date: Mon, 24 Sep 2018 16:24:16 +0000
Message-ID: <46923.c424036597@nixpkgs.nixlore.dev>
In-Reply-To: <46923@nixpkgs.nixlore.dev>
References: <46923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46923#issuecomment-424036597
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I just submitted a PR for a more complete fix (so things building *against* e2fsprogs still work): #47278 .
