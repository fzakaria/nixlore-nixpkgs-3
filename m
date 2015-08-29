From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 19:44:05 +0000
Message-ID: <9522.c136032853@nixpkgs.nixlore.dev>
In-Reply-To: <9522@nixpkgs.nixlore.dev>
References: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522#issuecomment-136032853
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With kde4, years ago, I had problems just due to finding a different `kdeinit4` on $PATH (or maybe some other than this executable). Since then, I was putting kde stuff only into `systemPackages` to avoid it (it's possible that `kde?.wrapper` can side-step that problem).
