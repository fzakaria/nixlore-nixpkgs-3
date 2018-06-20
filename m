From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Wed, 20 Jun 2018 05:55:38 +0000
Message-ID: <42291.c398632795@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398632795
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehhh... Something, somewhere is setting this variable for no good reason.
