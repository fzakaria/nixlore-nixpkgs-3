From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Tue, 14 Apr 2015 16:40:21 +0000
Message-ID: <7354.c92967904@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-92967904
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Do you get "infinite recursion encountered" with self written modules outside of nixpkgs tree ? If so, did you applied the changes mentioned in PR #6794 ?

With those hints - especially the "mkOption, mkIf" part, I'm not getting "infinite recursion encountered" with other "custom" modules so far.

@nbp 

But I noticed at least one more error related to #6794.

Hint: Apache SSL Virtual Hosts .

So I guess the mentioned PR is bigger regression than I thought. It seems to break almost any common config out there.
