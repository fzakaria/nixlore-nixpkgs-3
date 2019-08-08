From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: fix QT wrapping
Date: Thu, 08 Aug 2019 13:14:56 +0000
Message-ID: <66322.r272561378@nixpkgs.nixlore.dev>
In-Reply-To: <66322@nixpkgs.nixlore.dev>
References: <66322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66322#pullrequestreview-272561378
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See `qutebrowser` with as an example of how to do this. (the mkDerivationWith part)
And please wrap in `preFixup`.
