From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: use environment variable for script name
Date: Mon, 22 May 2017 08:18:07 +0000
Message-ID: <24525.c303031393@nixpkgs.nixlore.dev>
In-Reply-To: <24525@nixpkgs.nixlore.dev>
References: <24525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24525#issuecomment-303031393
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I think we should right away solve some other issues as well, like https://github.com/NixOS/nixpkgs/issues/24128. Unfortunately my shell scripting skills are far below mediocre so I would appreciate help with that.

I'll open a PR where I add a `sitecustomize.py` file to the `site-packages` folder that listens to `NIX_PYTHONPATH`. That way we also do not need to touch `PYTHONPATH`. We can work from there.
