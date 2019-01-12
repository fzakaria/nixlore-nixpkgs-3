From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: Wait for shell for twice as long (10m)
Date: Sat, 12 Jan 2019 13:10:22 +0000
Message-ID: <53828.c453746328@nixpkgs.nixlore.dev>
In-Reply-To: <53828@nixpkgs.nixlore.dev>
References: <53828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53828#issuecomment-453746328
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the test 30 times now, most of the times under load, without reproducing any failure. The 31st attempt failed, but with a differnt than usual error ("No space left on device" while creating the iso image, although there should've been plenty of space).

I'm getting less optimistic that this will fix anything, but lets try.
