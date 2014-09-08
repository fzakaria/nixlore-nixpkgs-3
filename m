From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] original stdenv modularization
Date: Mon, 08 Sep 2014 20:42:48 +0000
Message-ID: <4003.c54883981@nixpkgs.nixlore.dev>
In-Reply-To: <4003@nixpkgs.nixlore.dev>
References: <4003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4003#issuecomment-54883981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, maybe that unzip problem would cause failure. I didn't realize the hook is only used when explicitly depending on unzip.
