From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection wants to use darwin host otool instead of our stdenv one
Date: Tue, 22 Mar 2016 23:55:45 +0000
Message-ID: <12670.c200084396@nixpkgs.nixlore.dev>
In-Reply-To: <12670@nixpkgs.nixlore.dev>
References: <12670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12670#issuecomment-200084396
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real `otool` package is `cctools`. That `otool` thing looks ancient and should probably be removed.
