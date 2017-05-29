From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrim: Add service
Date: Mon, 29 May 2017 18:07:13 +0000
Message-ID: <26205.c304709228@nixpkgs.nixlore.dev>
In-Reply-To: <26205@nixpkgs.nixlore.dev>
References: <26205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26205#issuecomment-304709228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Interesting what to do with EFI partition, since fstrim still not supported by vfat. Distros what I've seen do nothing (don't even use discard flag for it).
