From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package MirageOS
Date: Sat, 09 Nov 2024 21:19:31 +0000
Message-ID: <23955.c2466463038@nixpkgs.nixlore.dev>
In-Reply-To: <23955@nixpkgs.nixlore.dev>
References: <23955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23955#issuecomment-2466463038
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The configuration stuff as seen here: https://mirage.io/docs/hello-world

I'm afraid I don't follow... Could you be more specific about what configuration you forsee having issues working with Nix? I've built multiple mirage unikernels with Nix (see https://github.com/RyanGibb/hillingar/blob/main/src/mirage.nix).

> Does anyone have a list of packages that we'd need to package in order to have meaningful and workable MirageOS packaging? If not, how could we compile one?

I would take the dependency closure of the particular unikernel you're looking at building, e.g. the contents of `duniverse`.
