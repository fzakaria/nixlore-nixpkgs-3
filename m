From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwgen-secure: init at 0.9.1
Date: Wed, 31 Jul 2019 07:12:13 +0000
Message-ID: <65618.r268821342@nixpkgs.nixlore.dev>
In-Reply-To: <65618@nixpkgs.nixlore.dev>
References: <65618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65618#pullrequestreview-268821342
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add `doCheck = false` because there's no checks.

Tested that it works, so with that we're good to merge.
