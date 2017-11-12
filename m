From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sun, 12 Nov 2017 20:23:30 +0000
Message-ID: <4990.c343764573@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-343764573
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out @grahamc took a stab at the issue of asserting that nixos user configuration is sane at #31034. So far the PRs do not overlap.
