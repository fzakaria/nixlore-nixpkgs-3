From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Increase Virtualbox disk image size"
Date: Thu, 25 Oct 2018 12:17:26 +0000
Message-ID: <48151.c433027887@nixpkgs.nixlore.dev>
In-Reply-To: <48151@nixpkgs.nixlore.dev>
References: <48151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48151#issuecomment-433027887
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh. Why would hydra spend more time on the bigger (sparse) image? Are we sure this wasn't just a sporadic timeout? (I would really like to see the virtualbox image have more headroom, which is now unfortunately reverted.)
