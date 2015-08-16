From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-app: init at git 2015/08/16
Date: Sun, 16 Aug 2015 11:37:54 +0000
Message-ID: <9277.c131530071@nixpkgs.nixlore.dev>
In-Reply-To: <9277@nixpkgs.nixlore.dev>
References: <9277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9277#issuecomment-131530071
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 I think we can get inspiration from `buildFHSUserEnv` [1] and `buildFHSChrootEnv` [2].  Then instead of making an FHS compliant environment, we can only mount the necessary resources.

But maybe this would be easier with `xdg-app-helper`, I have no idea.

[1] https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/build-fhs-userenv
[2] https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/build-fhs-chrootenv
