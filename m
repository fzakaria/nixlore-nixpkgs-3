From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: [WIP/RFC] let dbus activate via systemd
Date: Mon, 17 Oct 2016 13:47:34 +0000
Message-ID: <19622.c254212164@nixpkgs.nixlore.dev>
In-Reply-To: <19622@nixpkgs.nixlore.dev>
References: <19622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19622#issuecomment-254212164
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know `kdeconnect`, so pardon my ignorance: Is it really meant as system wide service? I thought the work on systemd to enable `graphical-session` is merely about user sessions.

Thanks for your work on dbus activation and this poc :+1:.
What are the next steps?
- Create a module for kdeconnect and move the systemd and dbus units there (would be even better if upstream shipped those files and we could just pick them up. The aliasing still needs to be done manually though.
