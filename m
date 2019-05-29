From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Wed, 29 May 2019 21:57:40 +0000
Message-ID: <61116.c497123888@nixpkgs.nixlore.dev>
In-Reply-To: <61116@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#issuecomment-497123888
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo the build log indicates an issue with clang not being able to build a binary... which indicates ci env issues? I'd rather not just blacklist darwin, but don't really know how to proceed.
