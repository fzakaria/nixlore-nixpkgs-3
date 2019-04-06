From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Sat, 06 Apr 2019 02:00:38 +0000
Message-ID: <59038.c480465173@nixpkgs.nixlore.dev>
In-Reply-To: <59038@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#issuecomment-480465173
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking it would be a good idea, for this package specifically, to use a patch with `substituteAll`.

And only because there's those two to hardcode.
