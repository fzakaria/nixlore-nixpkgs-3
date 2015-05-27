From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv does not pass libc tests
Date: Wed, 27 May 2015 15:26:30 +0000
Message-ID: <2387.c105957853@nixpkgs.nixlore.dev>
In-Reply-To: <2387@nixpkgs.nixlore.dev>
References: <2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2387#issuecomment-105957853
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman When you opened this issue, were you using ZFS, by any chance? If so, you were probably running into #5652, which caused the exact same failures.
