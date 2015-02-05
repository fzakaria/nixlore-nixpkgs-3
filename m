From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add non-root temporary FHS chrootenv
Date: Thu, 05 Feb 2015 16:49:36 +0000
Message-ID: <6177.c73080942@nixpkgs.nixlore.dev>
In-Reply-To: <6177@nixpkgs.nixlore.dev>
References: <6177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6177#issuecomment-73080942
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `ChrootEnv`, updated `chroot-user` script to relay signals to its child and to ensure cleanup, renamed `steamChrootEnv` to `steam` and added a warning.
