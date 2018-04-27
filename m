From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Fri, 27 Apr 2018 15:14:09 +0000
Message-ID: <39604.c385000935@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-385000935
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there's also a rocketchat web app, which on NixOS would be implemented as a service, there will need to be a way to distinguish the server side package (which doesn't exist yet) from this desktop app package: Because typically services, say postgres, have packages in the top-level.

As an example, this package can be named rocketchat-desktop while rocketchat could refer to the web app. Or, this package name can stay and the web app package be the one to take the rename.
