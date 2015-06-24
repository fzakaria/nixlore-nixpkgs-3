From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: update to 0.12.3 and build with qt5
Date: Wed, 24 Jun 2015 11:16:06 +0000
Message-ID: <8481.c114831551@nixpkgs.nixlore.dev>
In-Reply-To: <8481@nixpkgs.nixlore.dev>
References: <8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8481#issuecomment-114831551
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think the only way is to remove the 
 `propagatedBuildInputs += ..`
 `propagatedUserEnvPkgs += ...`
in the `setup-hook.sh`.
Will open another issue for it.
