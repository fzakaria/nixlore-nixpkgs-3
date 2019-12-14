From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tipp10: init at 3.1.0
Date: Sat, 14 Dec 2019 19:46:09 +0000
Message-ID: <75664.c565747035@nixpkgs.nixlore.dev>
In-Reply-To: <75664@nixpkgs.nixlore.dev>
References: <75664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75664#issuecomment-565747035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested only on Linux amd64.
It still throws an error about not being able to write to its nix store path at the first start, but then works fine.
Might be interesting for darwin users since the original qt4-based version from tipp10.com is not available for Mac OS Catalina.
