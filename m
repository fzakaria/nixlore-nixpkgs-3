From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Fri, 13 Jul 2018 09:13:41 +0000
Message-ID: <42610.c404776062@nixpkgs.nixlore.dev>
In-Reply-To: <42610@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#issuecomment-404776062
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace That's cargo cult security. If a user account can sudo to root without a password, then that user account is pretty much equivalent to root in security terms.
