From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Wed, 16 Oct 2019 11:33:56 +0000
Message-ID: <71178.c542657504@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-542657504
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scoates Another way to work around the bug, that doesn't require to patch anything is to call `python -m pip` instead of `pip`. That works as well an can be easily placed inside the shellHook if required.
