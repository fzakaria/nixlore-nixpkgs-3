From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 7.1 -> 7.3 and move to Qt5
Date: Thu, 19 Oct 2017 15:51:46 +0000
Message-ID: <30539.c337951998@nixpkgs.nixlore.dev>
In-Reply-To: <30539@nixpkgs.nixlore.dev>
References: <30539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30539#issuecomment-337951998
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently @lebastr published a fix for an older version, which actually attaches *deb package to the ./binaries folder of nixpkgs. 

https://github.com/lebastr/nixpkgs-channels/commit/fcdd9545b2c7cda37b459f80914e7afe328cfb7f

The fix do work, so if one could use third-party hosting to put the *deb and link to it then the problem with the 7.1 version would be solved (not sure about possible license issues).
