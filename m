From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set MAIL to mailspool
Date: Thu, 26 Feb 2015 17:48:37 +0000
Message-ID: <6571.c76227452@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571#issuecomment-76227452
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option suggested by #postfix is to make /var/mail a symlink to /var/spool/mail. This is apparently common.
