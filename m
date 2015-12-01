From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KeePass: add plugin support; include keefox
Date: Tue, 01 Dec 2015 21:37:24 +0000
Message-ID: <11206.c161103323@nixpkgs.nixlore.dev>
In-Reply-To: <11206@nixpkgs.nixlore.dev>
References: <11206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11206#issuecomment-161103323
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anicole yes please merge them. patch doesn't really change anything from functionality of keepass, just makes it more suitable for nix

could you make default value of `plugins` argument having default value `[]`? eg. `plugins ? []` 
it makes sense to have default empty list of plugins

please make that patch being in a file. if you need help paste traceback here and i'll help you.
