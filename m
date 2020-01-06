From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-control-center: 3.34.1 -> 3.34.2
Date: Mon, 06 Jan 2020 20:34:05 +0000
Message-ID: <77074.c571302913@nixpkgs.nixlore.dev>
In-Reply-To: <77074@nixpkgs.nixlore.dev>
References: <77074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77074#issuecomment-571302913
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs without problems. News:

- Updated translations

Applications
- Fix a memory leak

Background
- Fix crash if a BgRecentSource is unreffed during an async operation

Display
- Use correct mode for supported scale checking

Printer
- Provide a scheme to address parser

User Accounts
- Fix password dialog crashes and hangs
