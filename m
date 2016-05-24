From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Tue, 24 May 2016 18:52:21 +0000
Message-ID: <15674.c221367861@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221367861
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The semicolon is in the wrong place here.

Sorry for not testing. An updated patch is on the way...

> Also, syncthing-protocol has a syncthing-protocol011 counterpart, so perhaps that one also ought to have a syncthing-protocol012 added?

I asked on #syncthing, and it turns out that the protocol code is now included in syncthing. The protocol repository is maintained as a reference.
