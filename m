From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GNOME fixes
Date: Fri, 27 Mar 2020 11:05:09 +0000
Message-ID: <83403.c604940987@nixpkgs.nixlore.dev>
In-Reply-To: <83403@nixpkgs.nixlore.dev>
References: <83403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83403#issuecomment-604940987
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like «good» doesn't propagate «base», which I guess it probably should. So it looks like we simply lost «base» when removing clutter.
