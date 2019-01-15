From: "Calvin-L" <Calvin-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Tue, 15 Jan 2019 22:24:07 +0000
Message-ID: <47302.c454575162@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-454575162
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That shebang line is awful long. Could it be that MacOS has some maximum length for the shebang line? That would explain why shortening the line makes it work. If Bash has a longer maximum command length, then it also explains why invoking perl directly from Bash works.
