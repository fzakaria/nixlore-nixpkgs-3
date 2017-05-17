From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Wed, 17 May 2017 11:27:12 +0000
Message-ID: <25804.c302062016@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#issuecomment-302062016
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, the problem with importing **urllib2** persists in the Travis CI build of **boto** for GNU/Linux  (I am not sure why **boto** _and_ **boto3** are built). Shall I disable checking of **boto** in python3 with `doCheck = isPy27;` in a separate PR?
