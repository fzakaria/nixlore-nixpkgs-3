From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: use wrapQtAppsHook, unstable-2019-05-11 -> v2.1.7, adopt as maintainer
Date: Sun, 19 Jan 2020 01:12:57 +0000
Message-ID: <77994.r344970171@nixpkgs.nixlore.dev>
In-Reply-To: <77994@nixpkgs.nixlore.dev>
References: <77994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77994#pullrequestreview-344970171
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should use the qt specific deriver `mkDerivation` which automatically adds `wrapQtAppsHook` etc.
> https://nixos.org/nixpkgs/manual/#sec-language-qt
