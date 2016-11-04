From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt56.qtwebengine, qt57.qtwebengine: make them build
Date: Fri, 04 Nov 2016 22:47:58 +0000
Message-ID: <20010.c258566089@nixpkgs.nixlore.dev>
In-Reply-To: <20010@nixpkgs.nixlore.dev>
References: <20010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20010#issuecomment-258566089
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I spent quite a while trying to get update.py to work and it did... but only when I ran it myself. Any change I made which would produce even a semantically different path caused an error when building even though it had worked when I called update.py from the same relative position and with the same arguments. I have no idea what the issue is.

I have made a pull request for the old patch: #20174

On a somewhat related note I did notice that the rest of qt now uses python2 explicitly so if the patch works I'll make a new pull request to make qtwebengine consistent.
