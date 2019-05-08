From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.datasette: init at 0.27
Date: Wed, 08 May 2019 18:31:15 +0000
Message-ID: <61085.c490599641@nixpkgs.nixlore.dev>
In-Reply-To: <61085@nixpkgs.nixlore.dev>
References: <61085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61085#issuecomment-490599641
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be able to shuffle the order of the commits so that the dependent packages come _after_ their dependencies? This way there aren't any "broken" intermediary commit states, which makes bisecting nicer for everyone.
