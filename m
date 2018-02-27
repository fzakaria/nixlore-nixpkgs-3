From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Solving #30396
Date: Tue, 27 Feb 2018 21:58:15 +0000
Message-ID: <35896.c369041205@nixpkgs.nixlore.dev>
In-Reply-To: <35896@nixpkgs.nixlore.dev>
References: <35896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35896#issuecomment-369041205
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `/share/applications/emacsclient.desktop` is not the appropriate path for the desktop file. Maybe `${config.system.path}/share/applications/emacsclient.desktop` is preferable.
