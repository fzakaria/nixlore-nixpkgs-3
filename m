From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Wed, 20 Feb 2019 23:43:09 +0000
Message-ID: <51344.c465800924@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-465800924
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this as well and can confirm that, even when having tkinter in the python environment, a `pyplot.show()` just does nothing.
