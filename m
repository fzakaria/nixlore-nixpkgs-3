From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: regenerate CRAN packages
Date: Tue, 05 Jan 2016 16:33:48 +0000
Message-ID: <12126.c169052431@nixpkgs.nixlore.dev>
In-Reply-To: <12126@nixpkgs.nixlore.dev>
References: <12126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12126#issuecomment-169052431
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately that script does not catch all errors. :disappointed: Some issues pop only once you actually try to build all those packages, like `hydra.cryp.to` does. Anyway, those issues are real. Do you think you'll have a chance to look into them?
