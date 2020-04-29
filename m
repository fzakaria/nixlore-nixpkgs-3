From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Wed, 29 Apr 2020 15:51:34 +0000
Message-ID: <86317.c621300595@nixpkgs.nixlore.dev>
In-Reply-To: <86317@nixpkgs.nixlore.dev>
References: <86317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317#issuecomment-621300595
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: A better approach than do .pc file patching (as found by @jtojnar) might be to set an empty `QMAKE_DEFAULT_INCDIRS`. What do you think?

See discussion in #52457.
