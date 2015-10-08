From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python packages updates: numpy, scipy, scikit-learn, pyflakes
Date: Thu, 08 Oct 2015 08:08:35 +0000
Message-ID: <10255.c146451281@nixpkgs.nixlore.dev>
In-Reply-To: <10255@nixpkgs.nixlore.dev>
References: <10255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10255#issuecomment-146451281
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've tested that numpy builds and works, as well as a couple of dependents. However, because python 3.5 is now supported there are many more packages available that can fail. One-shot run on Hydra?
