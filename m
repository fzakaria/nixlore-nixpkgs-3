From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: use correct qtstyleplugins attribute
Date: Thu, 21 Nov 2019 15:13:53 +0000
Message-ID: <73868.c557129060@nixpkgs.nixlore.dev>
In-Reply-To: <73868@nixpkgs.nixlore.dev>
References: <73868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73868#issuecomment-557129060
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported in bef194f53bdee00b6e40a6551f2ab5eb175bedfd.

Thanks @IDF31 for fixing this. It's strange this didn't cause eval errors, perhaps lazy evaluation masked the issue.
