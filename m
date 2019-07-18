From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_5: fix crash when using file chooser dialog
Date: Thu, 18 Jul 2019 19:40:36 +0000
Message-ID: <65036.r263867494@nixpkgs.nixlore.dev>
In-Reply-To: <65036@nixpkgs.nixlore.dev>
References: <65036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65036#pullrequestreview-263867494
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Filechooser launches for me after clearing the `XDG_DATA_DIRS` of the shell environment and doing https://github.com/NixOS/nixpkgs/pull/65036#issuecomment-512952923

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
