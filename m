From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Fri, 25 Oct 2019 15:34:40 +0000
Message-ID: <71178.c546402642@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-546402642
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New pipenv fix https://github.com/NixOS/nixpkgs/pull/71800.

I do not see anything more actionable in this ticket. As I explained, by using `nix-shell` `$PYTHONPATH` will be set and this will cause issues as it will be prepended to whatever would be in `sys.path` already.
