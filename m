From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/update.nix for packages does not work
Date: Tue, 13 Mar 2018 08:07:33 +0000
Message-ID: <28875.c372579875@nixpkgs.nixlore.dev>
In-Reply-To: <28875@nixpkgs.nixlore.dev>
References: <28875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28875#issuecomment-372579875
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the problem was that the package with updateScript is `firefox-devedition-bin-unwrapped`, not `firefox-devedition-bin`. It was confusing because the error message was saying “does have” instead of “does not have”; I fixed that in 9b94dd099913ff0b881a9b7c2f17d0956222cf35.
