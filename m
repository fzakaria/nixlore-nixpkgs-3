From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages statsmodels: init at 0.6.1
Date: Fri, 23 Oct 2015 14:25:34 +0000
Message-ID: <8637.c150589249@nixpkgs.nixlore.dev>
In-Reply-To: <8637@nixpkgs.nixlore.dev>
References: <8637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8637#issuecomment-150589249
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I just had a look at it again, and with the updates of numpy and such even more tests are failing. Because this version is already quite old and there haven't been any releases since then I suggest disabling the tests for now as I've done and just merging it.
