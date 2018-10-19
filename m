From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell can't find ghc-pkg
Date: Fri, 19 Oct 2018 20:51:04 +0000
Message-ID: <47135.c431495187@nixpkgs.nixlore.dev>
In-Reply-To: <47135@nixpkgs.nixlore.dev>
References: <47135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47135#issuecomment-431495187
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need haskellEnv to be included for the ghc-pkg executable. Maybe try appending it to JUPYTER_PATH?
