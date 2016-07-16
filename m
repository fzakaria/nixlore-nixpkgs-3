From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloudclient build is failing on 16.03
Date: Sat, 16 Jul 2016 21:40:10 +0000
Message-ID: <17016.c233152419@nixpkgs.nixlore.dev>
In-Reply-To: <17016@nixpkgs.nixlore.dev>
References: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016#issuecomment-233152419
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO packages should not be distributed to compile with `-Werror`, which is really a development tool.
