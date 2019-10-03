From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Thu, 03 Oct 2019 15:40:40 +0000
Message-ID: <65399.c538001109@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-538001109
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora `mkDerivaiton` here is from `qt*`. Everyone should use `stdenv.mkDerivation` unless it's a qt application and needs that special deriver.

Though it was discussed if we could get a semi-automated way to figure out what expressions need to be fixed.
