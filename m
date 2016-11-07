From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Mon, 07 Nov 2016 18:54:12 +0000
Message-ID: <20197.c258927021@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-258927021
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and it works fine. I've used it for about an hour so far. Screen (un)locking works. Logging in and out works. Adding desktop widgets works.
Switching desktops works.

KRunner crashes very easily but already did so in 5.7.

An important note: user should not have installed kwin or any plasma packages in the personal profile.
