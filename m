From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weboob: fix build
Date: Thu, 14 Mar 2019 00:29:42 +0000
Message-ID: <57555.c472657972@nixpkgs.nixlore.dev>
In-Reply-To: <57555@nixpkgs.nixlore.dev>
References: <57555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57555#issuecomment-472657972
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should instead have been solved by adding `pyqt5` to `nativeBuildInputs` too.

Darn, I thought it was there and still didn't work for some reason.
I can make the other requested change with the override.
