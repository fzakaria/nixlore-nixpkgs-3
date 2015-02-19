From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 19 Feb 2015 21:04:30 +0000
Message-ID: <6447.c75135625@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-75135625
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley it should probably be `${coreutils}/bin/readlink -f`
