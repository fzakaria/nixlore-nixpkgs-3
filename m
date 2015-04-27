From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /run/mysqld now 0755 (instead 0700)
Date: Mon, 27 Apr 2015 10:52:31 +0000
Message-ID: <7482.c96607238@nixpkgs.nixlore.dev>
In-Reply-To: <7482@nixpkgs.nixlore.dev>
References: <7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7482#issuecomment-96607238
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw debian does umask 022 and mkdir without -m in his mysql-server postinst, so I guess it's 0755 by default and it's fine. Just also change the pidDir also to 755. Being it readable is no problem at all.
