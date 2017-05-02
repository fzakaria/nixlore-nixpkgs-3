From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsv: fixup
Date: Tue, 02 May 2017 18:56:10 +0000
Message-ID: <25449.c298728035@nixpkgs.nixlore.dev>
In-Reply-To: <25449@nixpkgs.nixlore.dev>
References: <25449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25449#issuecomment-298728035
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's an invalid use of ```callPackages```. Apparently it works on Linux stdenvs though because I don't see the error in Travis CI. Valid uses of ```callPackages``` still work fine though.
