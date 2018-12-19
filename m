From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vagrant: build and install vagrant-libvirt plugin
Date: Wed, 19 Dec 2018 11:01:54 +0000
Message-ID: <52413.c448555267@nixpkgs.nixlore.dev>
In-Reply-To: <52413@nixpkgs.nixlore.dev>
References: <52413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52413#issuecomment-448555267
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht I think you might have accidentally put the wrong hash. `0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y` seems to be the hash for netrc, as seen here: https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/servers/monitoring/sensu/gemset.nix#L198-L205
