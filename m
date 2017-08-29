From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell doesn't build because of gjs-internals dependency
Date: Tue, 29 Aug 2017 11:18:25 +0000
Message-ID: <28658.c325633238@nixpkgs.nixlore.dev>
In-Reply-To: <28658@nixpkgs.nixlore.dev>
References: <28658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28658#issuecomment-325633238
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sliding off-topic, but any commit can do anything with the files.  They in fact specify only the new tree state and the parent commits.  You update fast-forward if (and only if) going backwards over these parent pointers.
