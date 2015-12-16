From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper doesn't handle arguments specified in response files
Date: Wed, 16 Dec 2015 15:23:06 +0000
Message-ID: <11762.c165140213@nixpkgs.nixlore.dev>
In-Reply-To: <11762@nixpkgs.nixlore.dev>
References: <11762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11762#issuecomment-165140213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that something isn't quoted properly in the wrapper, as `@` is certainly a bash-active character.
