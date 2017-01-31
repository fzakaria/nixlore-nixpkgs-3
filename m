From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tetex: mark as broken, migrate packages to texlive
Date: Tue, 31 Jan 2017 07:35:51 +0000
Message-ID: <22279.c276294460@nixpkgs.nixlore.dev>
In-Reply-To: <22279@nixpkgs.nixlore.dev>
References: <22279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22279#issuecomment-276294460
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this isn't a problem with `tetex` to `texlive.combined.schema-basic`. Look at https://groups.google.com/forum/#!topic/asciidoc/uUJz3TkOhks
So maybe the best thing would be to drop latex-support or leave it as it is (with broken latex-backend).
