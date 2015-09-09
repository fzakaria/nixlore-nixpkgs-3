From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages numba: init at 0.21.0
Date: Wed, 09 Sep 2015 13:05:08 +0000
Message-ID: <9516.c138903406@nixpkgs.nixlore.dev>
In-Reply-To: <9516@nixpkgs.nixlore.dev>
References: <9516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9516#issuecomment-138903406
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling static linking of libstdc++ did the trick.
