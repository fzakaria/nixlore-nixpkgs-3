From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starfish: disable due to incompatible dependencies
Date: Mon, 16 Dec 2019 20:53:45 +0000
Message-ID: <75744.c566238352@nixpkgs.nixlore.dev>
In-Reply-To: <75744@nixpkgs.nixlore.dev>
References: <75744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75744#issuecomment-566238352
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that is a good point. So brings up the question we mark `broken=true` and in the future when 0.16.3 is release we attempt to rebuild the package?
