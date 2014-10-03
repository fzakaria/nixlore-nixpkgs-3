From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Update to 2.1.2
Date: Fri, 03 Oct 2014 17:06:41 +0000
Message-ID: <4375.c57824395@nixpkgs.nixlore.dev>
In-Reply-To: <4375@nixpkgs.nixlore.dev>
References: <4375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4375#issuecomment-57824395
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this mass-rebuild? Looking at Travis, it seems like everything that uses `fetchgit` is affected although it may just be from the Bash update overlap.
