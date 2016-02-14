From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker network / socket issues
Date: Sun, 14 Feb 2016 12:11:27 +0000
Message-ID: <11478.c183880642@nixpkgs.nixlore.dev>
In-Reply-To: <11478@nixpkgs.nixlore.dev>
References: <11478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-183880642
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likewise, I just moved from 15.09 to unstable, and had to set `virtualisation.docker.socketActivation = false;` to get Docker working again.
