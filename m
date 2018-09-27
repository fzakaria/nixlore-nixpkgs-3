From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Thu, 27 Sep 2018 13:48:21 +0000
Message-ID: <46229.c425099377@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229#issuecomment-425099377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gdb does not work from nixpkgs on darwin anyway because it is not signed at the moment, which is required for ptrace users.
