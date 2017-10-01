From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: Qt4 -> Qt5, disable emu-compatibility.com in About menu
Date: Sun, 01 Oct 2017 03:23:38 +0000
Message-ID: <29899.c333350658@nixpkgs.nixlore.dev>
In-Reply-To: <29899@nixpkgs.nixlore.dev>
References: <29899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29899#issuecomment-333350658
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case the nicer option is to add a ```useSDL``` flag (in the SDL case) and avoid passing the ```null```s.
