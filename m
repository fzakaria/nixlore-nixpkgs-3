From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minder: init at 1.5.0
Date: Fri, 07 Jun 2019 06:31:16 +0000
Message-ID: <62808.r246932694@nixpkgs.nixlore.dev>
In-Reply-To: <62808@nixpkgs.nixlore.dev>
References: <62808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62808#pullrequestreview-246932694
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Have tested with nix-review and I can't see anything obviously wrong with the code. My only concern is that the executable file is called `com.github.phase1geo.minder`. I found this a bit confusing so it could be worth patching this to just be `minder`

Reviewed-by: alexarice <alexarice@users.noreply.github.com>
