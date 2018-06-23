From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails: No space left on device
Date: Sat, 23 Jun 2018 13:57:06 +0000
Message-ID: <34091.c399680215@nixpkgs.nixlore.dev>
In-Reply-To: <34091@nixpkgs.nixlore.dev>
References: <34091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34091#issuecomment-399680215
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ```No space left on device```  error is expected if you actually run out of space when trying to compile a large package in ```/tmp```. If you are seeing this for other reasons, please re-open.
