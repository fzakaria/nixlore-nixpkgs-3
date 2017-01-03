From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSX: fixDarwinDylibNames should be part of stdenv builder
Date: Tue, 03 Jan 2017 21:47:28 +0000
Message-ID: <21624.c270234234@nixpkgs.nixlore.dev>
In-Reply-To: <21624@nixpkgs.nixlore.dev>
References: <21624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21624#issuecomment-270234234
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems fine to be run by default to me. I guess we can test and see if anything breaks, but we could still make it optional, defaulting to on.
