From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Sun, 24 Feb 2019 16:14:44 +0000
Message-ID: <53143.c466790573@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#issuecomment-466790573
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff Do you think you could replace your usage of `lynx` with `curl` and some ad-hoc matching on html elements? If you don't, as it's for an update script it's likely not that bad, but it'd for sure be cleaner to.
