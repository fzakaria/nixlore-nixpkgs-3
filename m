From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iputils: 20151218 -> 20161105
Date: Thu, 16 Feb 2017 09:20:38 +0000
Message-ID: <22822.c280277184@nixpkgs.nixlore.dev>
In-Reply-To: <22822@nixpkgs.nixlore.dev>
References: <22822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22822#issuecomment-280277184
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should mention in the release notes that ping6 and tracepath6 are not available anymore. These are common tools in the Linux userland.

Also note that there are multiple references to ping6 in pkgs and nixos.
