From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redundant option for specifying ip address?
Date: Sat, 24 Feb 2018 11:35:27 +0000
Message-ID: <34257.c368222307@nixpkgs.nixlore.dev>
In-Reply-To: <34257@nixpkgs.nixlore.dev>
References: <34257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34257#issuecomment-368222307
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR has been merged. In 18.03 the only options will be `networking.interfaces.<name?>.ipv{4,6}.addresses`.
