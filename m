From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: add patch to allow setting session
Date: Mon, 20 Jan 2020 09:26:37 +0000
Message-ID: <78059.c576184371@nixpkgs.nixlore.dev>
In-Reply-To: <78059@nixpkgs.nixlore.dev>
References: <78059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78059#issuecomment-576184371
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this patch should be upstreamed anyway, but I do not know what happened with the project as last commit is from 2014. Do you know any other alternative to `xss-lock`? Also `GRAPHICAL_SESSION_ID` should be `XDG_SESSION_ID`, will fix that.
