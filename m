From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerc: 0.1.4 -> 0.2.1; add ncurses to PATH
Date: Tue, 30 Jul 2019 12:34:23 +0000
Message-ID: <65572.c516399286@nixpkgs.nixlore.dev>
In-Reply-To: <65572@nixpkgs.nixlore.dev>
References: <65572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65572#issuecomment-516399286
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse `infocmp`, which aerc's TUI library [uses](https://github.com/gdamore/tcell/blob/ca8fb5bcc94b37b52eb8508d3ed8753e4762e83f/terminfo/dynamic/dynamic.go#L15-L20) to convert terminfo files to its own format.
