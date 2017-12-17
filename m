From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running updatedb on the cli tries to write to /nix/store which is a read-only file system
Date: Sun, 17 Dec 2017 07:17:35 +0000
Message-ID: <24250.c352237005@nixpkgs.nixlore.dev>
In-Reply-To: <24250@nixpkgs.nixlore.dev>
References: <24250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24250#issuecomment-352237005
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seem to have been fixed. Works for me on 18.03.git.4e7deb7. Please close.
