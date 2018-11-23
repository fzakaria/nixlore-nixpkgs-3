From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba failing to start
Date: Fri, 23 Nov 2018 04:31:21 +0000
Message-ID: <34743.c441154671@nixpkgs.nixlore.dev>
In-Reply-To: <34743@nixpkgs.nixlore.dev>
References: <34743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34743#issuecomment-441154671
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the failure occurs when using a samba configuration option, the issue is likely not in packaging.

Try examining `/var/log/samba/log.nmbd`

If this is no longer an issue, please close.
