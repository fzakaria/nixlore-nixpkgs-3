From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidlna: provide configuration option for announce interval
Date: Tue, 28 Jan 2020 12:14:46 +0000
Message-ID: <78024.c579217631@nixpkgs.nixlore.dev>
In-Reply-To: <78024@nixpkgs.nixlore.dev>
References: <78024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78024#issuecomment-579217631
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz It did help me with Skifta to see the Server soon after firing up the app. I guess a shorter announce-interval also helps with other Clients.
I kindly ask for merging this soon, as has already been done for the backport (https://github.com/NixOS/nixpkgs/pull/78025).

edit: Just tested with VLC on Ubuntu 18.04 as client and miniDLNA on NixOS stable as server, announce interval set to 60 seconds. The server was quickly detected after clicking the Universal Plug'n'Pray entry in the playlist window.

Remeber you have to explicitly open TCP port 8200 for miniDLNA.
