From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] FreeBSD support
Date: Mon, 23 Nov 2015 16:03:48 +0000
Message-ID: <10816.c158980203@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816#issuecomment-158980203
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I stand corrected. But currently I am not focusing on the pure stdenv anyway, and most issues seem related to the use of clang. Once I hit the first issue with the FreeBSD clang that requires patching it, I will probably start working on the stdenv. For example, this is the issue I am currenly trying to work around: https://mariadb.atlassian.net/browse/MDEV-5944 which is a problem that would not be fixed by switching to our own stdenv.
