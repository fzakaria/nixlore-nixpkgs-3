From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde5.kile: init at git 2016-02-12
Date: Fri, 12 Feb 2016 16:17:23 +0000
Message-ID: <12950.c183392919@nixpkgs.nixlore.dev>
In-Reply-To: <12950@nixpkgs.nixlore.dev>
References: <12950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12950#issuecomment-183392919
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried adding okular to buildInputs, but still, cmake complained it couldn't find okular.

It's probably looking for the Qt 5 version of Okular. There hasn't been a public release of that version yet, so the one in Nixpkgs is still on Qt 4.
