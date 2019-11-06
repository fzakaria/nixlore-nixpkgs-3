From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: delay/remove 4 deprecation warnings
Date: Wed, 06 Nov 2019 23:33:05 +0000
Message-ID: <72260.c550549431@nixpkgs.nixlore.dev>
In-Reply-To: <72260@nixpkgs.nixlore.dev>
References: <72260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72260#issuecomment-550549431
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `mkStrict`: Marked as obsolete for over 5 years since 90a7711e086
- `nixpkgsVersion`: Marked as deprecated for over a year since 9274ea39034
- `showVal`: Marked as deprecated for over a year since a7fdd10bf32
- `zip`: Marked as deprecated for over 6 years since fcbc4fe9ffe5

I think we can get rid of `mkStrict` and `zip`, the others should probably stay for a bit longer.
