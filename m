From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 26 Aug 2018 22:46:38 +0000
Message-ID: <39329.c416078442@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416078442
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr you asked in a comment if we should also test stateVersion=18.03. When I tried to post my answer, my browser got stuck, and after reload your comment and my answer were both gone. Don't know what happened....

Anyway, we can also add the tests for stateVersion=18.03. I was a bit reluctant to add that variable because that would increase it from 4 to 8 tests. But I can add them to be more complete.
