From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 23:55:03 +0000
Message-ID: <31080.c341277804@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341277804
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second point is OK, could you submit a pull request?

As for the first point, it should be simpler to compile .pyc after copying .py files into the store.
