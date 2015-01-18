From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: loader: added generic config.boot.loader.timeout option
Date: Sun, 18 Jan 2015 16:38:33 +0000
Message-ID: <5772.c70415002@nixpkgs.nixlore.dev>
In-Reply-To: <5772@nixpkgs.nixlore.dev>
References: <5772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5772#issuecomment-70415002
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific options aren't really deprecated though. It would often be better to use the new generic option, but there probably are use-cases where using the option specific to the bootloader is good as well (I think).
