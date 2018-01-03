From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: universal-ctags can't create tempfile
Date: Wed, 03 Jan 2018 01:23:46 +0000
Message-ID: <33124.c354919061@nixpkgs.nixlore.dev>
In-Reply-To: <33124@nixpkgs.nixlore.dev>
References: <33124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33124#issuecomment-354919061
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay
 `export TMPDIR=/tmp`  fix the problem but I don't like the wrapper solution because that means something is wrong with the universal-ctag default behaviour
Here you are the code
https://github.com/universal-ctags/ctags/blob/master/main/routines.c
