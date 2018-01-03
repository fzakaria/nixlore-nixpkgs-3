From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotty in conflict with Scala
Date: Wed, 03 Jan 2018 11:01:08 +0000
Message-ID: <31858.c354985978@nixpkgs.nixlore.dev>
In-Reply-To: <31858@nixpkgs.nixlore.dev>
References: <31858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31858#issuecomment-354985978
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh for your comment. Dotty is a new experimental version of Scala, so I guess people might install it to play around with the REPL etc. 

So I decided to make a wrapped version of dotty that exposes only its bin folder.
