From: "chrisdone" <chrisdone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellMode ghci-ng: <command line>: cannot satisfy -package-id
Date: Fri, 20 Feb 2015 00:11:27 +0000
Message-ID: <6466.c75166360@nixpkgs.nixlore.dev>
In-Reply-To: <6466@nixpkgs.nixlore.dev>
References: <6466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6466#issuecomment-75166360
X-GitHub-Login: chrisdone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, does the version of GHC that ghci-ng is built with match the version of GHC that your package set (and possible sandbox) was made with?
