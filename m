From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Solving #30396
Date: Sat, 03 Mar 2018 16:37:46 +0000
Message-ID: <35896.c370161142@nixpkgs.nixlore.dev>
In-Reply-To: <35896@nixpkgs.nixlore.dev>
References: <35896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35896#issuecomment-370161142
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/share/applications/emacsclient.desktop` as `destination` of the `writeTextFile` causes the file to be linked to `/run/current-system/sw/share/applications/emacsclient.desktop`. So I still don't see the difference. what am i missing?
What's still needed to be done to merge?
