From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Mon, 10 Jul 2017 04:01:55 +0000
Message-ID: <26924.c313996521@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-313996521
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... Since this PR is still open I will continue to push my Pharo related fixes here. The latest is a downgrade to gcc 4.8 to work-around a segfault crash when forking a subprocess (2b3dcfa
). Have to revisit this when upstream work out what is happening there.

I have reached out for help with identifying a suitable test suite for the VM to find this problems more proactively.
