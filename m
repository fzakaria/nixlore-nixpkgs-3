From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: 1.11.4 -> 1.11.5
Date: Sun, 27 Jan 2019 10:12:57 +0000
Message-ID: <54658.c457905090@nixpkgs.nixlore.dev>
In-Reply-To: <54658@nixpkgs.nixlore.dev>
References: <54658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54658#issuecomment-457905090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] from the announcement I expect we need to update `go_1_10`; I'm not sure about `_1_9`.  /cc maintainers missed by Borg: @orivej, @velovix.

It's not a big rebuild, so it seems suitable for direct merge to master.  Let's check darwin as well:
@GrahamcOfBorg build go
