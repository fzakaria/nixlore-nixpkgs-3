From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.reprex fails to install
Date: Wed, 11 Jul 2018 14:19:53 +0000
Message-ID: <43326.c404186837@nixpkgs.nixlore.dev>
In-Reply-To: <43326@nixpkgs.nixlore.dev>
References: <43326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43326#issuecomment-404186837
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error in system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE) :
  error in running command

Probably `which` is required for installation.
