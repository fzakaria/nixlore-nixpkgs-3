From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: include libiconv on darwin
Date: Sun, 01 Oct 2017 03:21:26 +0000
Message-ID: <29938.c333350598@nixpkgs.nixlore.dev>
In-Reply-To: <29938@nixpkgs.nixlore.dev>
References: <29938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29938#issuecomment-333350598
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is that adding ```autoreconfHook``` to the nativeBuildInputs will inject autoconf, automake, libtool and gettext as inputs. Couldn't we do exactly the same thing with libiconv when running on darwin from the same hook?
