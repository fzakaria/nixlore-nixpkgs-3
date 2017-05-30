From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i2pd service fails to start
Date: Tue, 30 May 2017 14:50:30 +0000
Message-ID: <26177.c304903017@nixpkgs.nixlore.dev>
In-Reply-To: <26177@nixpkgs.nixlore.dev>
References: <26177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26177#issuecomment-304903017
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zetok what is your output of `grep avx -c /proc/cpuinfo`? should be fixed with 1e51fdc2cd77f3f68fe12406de002dd21bdcae01
