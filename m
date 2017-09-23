From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oslo-config: fix build
Date: Sat, 23 Sep 2017 11:42:43 +0000
Message-ID: <29602.c331628599@nixpkgs.nixlore.dev>
In-Reply-To: <29602@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602#issuecomment-331628599
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh is there a command which builds all the packages dependent on the packages i touched? i tried `nox-review pr` but it always crashes with 
```
subprocess.CalledProcessError: Command '['git', 'checkout', '--quiet', '35f205a4b624bceca7c53b9c19ddac5f37a5ae4c']' returned non-zero exit status 1
```

I will add myself to the list of maintainers for the tools i need in nixpkgs 👍
