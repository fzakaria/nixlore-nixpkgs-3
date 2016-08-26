From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql inconsistent dataDir setting
Date: Fri, 26 Aug 2016 15:29:11 +0000
Message-ID: <17998.c242767783@nixpkgs.nixlore.dev>
In-Reply-To: <17998@nixpkgs.nixlore.dev>
References: <17998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17998#issuecomment-242767783
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile a  `TODO` in the mysql module says it should be put in to `/var/db/mysql`. My vote is for `/var/lib/mysql` :)
