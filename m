From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Thu, 02 Jun 2016 13:28:35 +0000
Message-ID: <12072.c223291173@nixpkgs.nixlore.dev>
In-Reply-To: <12072@nixpkgs.nixlore.dev>
References: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072#issuecomment-223291173
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: it "works" because now only `.out` is installed and not `.lib`. If you forced installing both, you would run into this problem again, but I can't see why someone might want both outputs in their _user_ env.
