From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Sun, 11 Nov 2018 21:11:27 +0000
Message-ID: <49054.c437705345@nixpkgs.nixlore.dev>
In-Reply-To: <49054@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#issuecomment-437705345
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh haha, I just now realized that @srhb said to add `doCheck = false;` and I said to remove it again.

@srhb I think it's better to make it try to run tests anyways, even if there aren't any, because future versions of the package might do have them.
