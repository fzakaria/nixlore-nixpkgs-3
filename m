From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: init at 1.3.0
Date: Wed, 15 Apr 2020 14:47:16 +0000
Message-ID: <83537.c614084216@nixpkgs.nixlore.dev>
In-Reply-To: <83537@nixpkgs.nixlore.dev>
References: <83537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83537#issuecomment-614084216
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing, explaining and your receptiveness on discourse :rocket:. Currently, there is only #83028, which should probably also go the  `mkDerivation` way.

I wonder if we should document somewhere in the manual that `mkDerivation` should be preferred over `fetchzip` for font packages. What do you think?
