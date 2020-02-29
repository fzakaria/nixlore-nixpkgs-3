From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix OfBorg CI
Date: Sat, 29 Feb 2020 00:21:58 +0000
Message-ID: <81334.c592789212@nixpkgs.nixlore.dev>
In-Reply-To: <81334@nixpkgs.nixlore.dev>
References: <81334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81334#issuecomment-592789212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't like touching release.nix, but it's odd that stack is only listed in the darwin outputs. All other platforms don't have it.
