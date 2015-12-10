From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Thu, 10 Dec 2015 08:16:33 +0000
Message-ID: <11587.c163530514@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-163530514
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My plan was to use `wheel` could to do `setup.py` -> `setup.json` conversion and extract all information from there. The JSON files should be stored in a git repository for "caching" :)
