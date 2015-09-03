From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.pathsToLink = [ "/share" ];
Date: Thu, 03 Sep 2015 09:13:55 +0000
Message-ID: <9622.c137387487@nixpkgs.nixlore.dev>
In-Reply-To: <9622@nixpkgs.nixlore.dev>
References: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622#issuecomment-137387487
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: because this bloats the system profile. (`/share` can easily produce a few dozen megabytes of symlinks, which need to be regenerated on almost every configuration change.)
