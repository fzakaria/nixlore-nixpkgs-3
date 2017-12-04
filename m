From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 04 Dec 2017 22:09:13 +0000
Message-ID: <24986.c349122986@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349122986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Typically these kind of things are kept impure for during runtime, that is, you need to explicitly install yourself hunspell with certain dictionaries.

In that case we would want to replace `/usr/share/hunspell` with just `hunspell`, add `customHunspell` to `checkInputs` and mention  the need to install them in a comment at the top of the file or in the `longDescription` (not sure which is more idiomatic).
