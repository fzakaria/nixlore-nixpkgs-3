From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) terminfo-extra: init
Date: Mon, 11 Jun 2018 15:24:34 +0000
Message-ID: <41544.c396283041@nixpkgs.nixlore.dev>
In-Reply-To: <41544@nixpkgs.nixlore.dev>
References: <41544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41544#issuecomment-396283041
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer If it is an output of ncurses I suspect it could easily lead to infinite cycles if ncurses is also needed to build the terminal emulator's dependencies (think of python).
