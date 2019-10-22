From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip2nix doesn't find pip module
Date: Tue, 22 Oct 2019 11:35:35 +0000
Message-ID: <71545.c544920112@nixpkgs.nixlore.dev>
In-Reply-To: <71545@nixpkgs.nixlore.dev>
References: <71545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71545#issuecomment-544920112
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression was broken because it did not include pip. I added it, however, it needs an older version of pip. I've now marked it as broken and will close this because upstream should really make it compatible with a newer pip.
