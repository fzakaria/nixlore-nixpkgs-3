From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace /usr/bin/python in ansible modules
Date: Thu, 07 Jan 2016 23:22:09 +0000
Message-ID: <12217.c169838696@nixpkgs.nixlore.dev>
In-Reply-To: <12217@nixpkgs.nixlore.dev>
References: <12217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12217#issuecomment-169838696
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, definitely not saying I'm a fan of that scheme, that's how most of Ansible works, by taking their local modules, rewriting the source, and shipping them to remote computers.
