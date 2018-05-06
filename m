From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add GNOME Flashback support.
Date: Sun, 06 May 2018 20:15:36 +0000
Message-ID: <26528.c386909933@nixpkgs.nixlore.dev>
In-Reply-To: <26528@nixpkgs.nixlore.dev>
References: <26528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26528#issuecomment-386909933
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this, updated the packages and fixed some paths and it seems to work:

https://github.com/jtojnar/nixpkgs/tree/flashback

We do not have compiz packaged and probably should not attempt to it since it is even deader than metacity.
