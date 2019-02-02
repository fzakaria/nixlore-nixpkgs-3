From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Sat, 02 Feb 2019 16:24:55 +0000
Message-ID: <42379.c459978085@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-459978085
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thank you!  The `ulimit -s 100000` work-around given there lets `nixos-rebuild` work again!
