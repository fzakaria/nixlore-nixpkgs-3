From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: Add --debug flag to update.py.
Date: Fri, 27 Mar 2020 21:53:01 +0000
Message-ID: <83008.c605330790@nixpkgs.nixlore.dev>
In-Reply-To: <83008@nixpkgs.nixlore.dev>
References: <83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83008#issuecomment-605330790
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you achieve the same behavior when setting processes to 1 ? this is less code.
The flag could just change the default of 30 to 1, though I think it might be safer to globally default to 1 (better have it working and let people look into how to speedup).
