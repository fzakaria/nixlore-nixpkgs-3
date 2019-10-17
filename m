From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Thu, 17 Oct 2019 00:05:48 +0000
Message-ID: <67806.c542940429@nixpkgs.nixlore.dev>
In-Reply-To: <67806@nixpkgs.nixlore.dev>
References: <67806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806#issuecomment-542940429
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to use `libsForQt5.callPackage` specifically, because we need to ensure that all dependencies are built with the same version of Qt.
