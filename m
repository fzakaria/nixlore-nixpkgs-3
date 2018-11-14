From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: set to umask to 0077
Date: Wed, 14 Nov 2018 09:43:58 +0000
Message-ID: <49840.c438600564@nixpkgs.nixlore.dev>
In-Reply-To: <49840@nixpkgs.nixlore.dev>
References: <49840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49840#issuecomment-438600564
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification! That makes perfect sense now. It is rather subtle how umask is applied here. The systemd man pages are not very clear in that respect.
