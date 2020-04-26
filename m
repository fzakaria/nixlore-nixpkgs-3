From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-installer: use temporary directory on target filesystem
Date: Sun, 26 Apr 2020 09:52:15 +0000
Message-ID: <85996.c619520327@nixpkgs.nixlore.dev>
In-Reply-To: <85996@nixpkgs.nixlore.dev>
References: <85996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85996#issuecomment-619520327
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this should be behind a flag or something?

This should be default behavior. Installer should work under any conditions without obscure flags or environment variables.
Temporary directory can still be changed using `TMPDIR` environment variable by expert users but i don't see much reason to do so.
