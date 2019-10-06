From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.dbus: multiple addresses patch
Date: Sun, 06 Oct 2019 08:52:35 +0000
Message-ID: <68529.c538725117@nixpkgs.nixlore.dev>
In-Reply-To: <68529@nixpkgs.nixlore.dev>
References: <68529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68529#issuecomment-538725117
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have `dbus-1.2.11` in `haskell-updates` already. It's not used by default yet, because LTS Haskell still recommends the 1.2.7 version. I suppose that would change with the next release.
