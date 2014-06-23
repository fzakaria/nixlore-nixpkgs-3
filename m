From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker: update to version 1.0.1
Date: Mon, 23 Jun 2014 22:37:05 +0000
Message-ID: <3028.c46911298@nixpkgs.nixlore.dev>
In-Reply-To: <3028@nixpkgs.nixlore.dev>
References: <3028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3028#issuecomment-46911298
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure systemd units from docker have any use in nixos? Well you
could copy them for non nixos distros, but in nixos we usually define
modules by ourselves.
On Jun 24, 2014 12:34 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> That's what nixos module is supposed to do.
> On Jun 23, 2014 10:38 PM, "Paul Colomiets" notifications@github.com
> wrote:
> 
> > Also shouldn't group "docker" somehow be automatically added?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/3028#issuecomment-46898656.
