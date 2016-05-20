From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: do not pass missing dirs to find
Date: Fri, 20 May 2016 12:00:14 +0000
Message-ID: <15405.c220587497@nixpkgs.nixlore.dev>
In-Reply-To: <15405@nixpkgs.nixlore.dev>
References: <15405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15405#issuecomment-220587497
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in this particular case the problem is `return` in #15339 (the first one in `stripDirs`).
