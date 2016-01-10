From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.extraConfig: "Match" configuration may be prepended, sshd fails
Date: Sun, 10 Jan 2016 01:35:10 +0000
Message-ID: <12265.c170299576@nixpkgs.nixlore.dev>
In-Reply-To: <12265@nixpkgs.nixlore.dev>
References: <12265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12265#issuecomment-170299576
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the exact same problem. After some research I found out you can "close" the block with `Match All`.  Anyway, I like the idea of having `openssh.match.`
