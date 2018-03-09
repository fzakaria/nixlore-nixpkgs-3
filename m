From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumping ATS2 version form 0.3.7 to 0.3.9
Date: Fri, 09 Mar 2018 07:21:26 +0000
Message-ID: <36552.c371733935@nixpkgs.nixlore.dev>
In-Reply-To: <36552@nixpkgs.nixlore.dev>
References: <36552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36552#issuecomment-371733935
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should it be a hook or as `makeWrapper`?

Hm, surprisingly, it doesn't seem to recheck the library during the build anymore.  Seems to build and start fine. But making a wrapper might be a good idea.
