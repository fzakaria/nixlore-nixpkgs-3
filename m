From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile should not use LD_LIBRARY_PATH
Date: Tue, 24 Nov 2015 11:13:27 +0000
Message-ID: <11219.c159233482@nixpkgs.nixlore.dev>
In-Reply-To: <11219@nixpkgs.nixlore.dev>
References: <11219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11219#issuecomment-159233482
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About PATH and PYTHONPATH, they should probably be unset when child processes are spawned by qtile.
