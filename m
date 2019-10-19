From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Sat, 19 Oct 2019 03:02:22 +0000
Message-ID: <71178.c544068170@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-544068170
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mawis: By the way, for me, simply removing `python37Packages.pip` but leaving `python37Packages.virtualenv` worked. I can still create a virtualenv with `pip` inside of it. And it works!
