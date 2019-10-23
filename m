From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Wed, 23 Oct 2019 05:30:05 +0000
Message-ID: <71178.c545273558@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-545273558
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an issue with `pipenv` that a certain commit wraps it with `PYTHONPATH` which is bad.

What commit and is there a fix coming?

Me using `python37Packages.pip` like that was to replicate what happens with `pipenv` at the moment. Is there more info somewhere how `python37Packages` should be used, and what it means for it to run Python's setup hook?
