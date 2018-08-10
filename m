From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.15 -> 1.17
Date: Fri, 10 Aug 2018 15:47:03 +0000
Message-ID: <44296.c412123950@nixpkgs.nixlore.dev>
In-Reply-To: <44296@nixpkgs.nixlore.dev>
References: <44296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44296#issuecomment-412123950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually a portable mistake in the code, only on Linux the warning is not fatal (not sure why).

EDIT: upstream has bugfixes for this and another problem on master http://git.gnu.org.ua/cgit/gdbm.git/log/
