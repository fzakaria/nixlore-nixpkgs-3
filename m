From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request for mypy update
Date: Mon, 06 Nov 2017 14:16:49 +0000
Message-ID: <31304.c342161116@nixpkgs.nixlore.dev>
In-Reply-To: <31304@nixpkgs.nixlore.dev>
References: <31304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31304#issuecomment-342161116
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was wondering why TypedDict was not recognized, that's because it depends on an extra package `mypy_extensions` cf http://mypy.readthedocs.io/en/latest/kinds_of_types.html#typeddict 
I was eager to try that feature but they say it's unstable so I guess it can wait :)
