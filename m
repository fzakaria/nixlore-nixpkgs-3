From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish_update_completions is broken
Date: Sun, 21 Feb 2016 06:42:52 +0000
Message-ID: <12822.c186760968@nixpkgs.nixlore.dev>
In-Reply-To: <12822@nixpkgs.nixlore.dev>
References: <12822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12822#issuecomment-186760968
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fish_update_completions` unconditionally runs this Python code which runs `manpath`: https://github.com/fish-shell/fish-shell/blob/613739ba072deffb7c0447de02c4a5a3ce296add/share/tools/create_manpage_completions.py#L878-L898
