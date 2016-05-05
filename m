From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn Time is missing runtime dependencies
Date: Thu, 05 May 2016 23:52:59 +0000
Message-ID: <15120.c217312669@nixpkgs.nixlore.dev>
In-Reply-To: <15120@nixpkgs.nixlore.dev>
References: <15120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15120#issuecomment-217312669
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of removing it, perhaps replace the expression with a `throw "Removed from nixpkgs. See https://github.com/NixOS/nixpkgs/issues/15120"`?
