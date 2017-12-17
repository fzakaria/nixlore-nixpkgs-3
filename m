From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls-3.6.1 checks fail on CentOS 7
Date: Sun, 17 Dec 2017 19:56:39 +0000
Message-ID: <32767.c352280945@nixpkgs.nixlore.dev>
In-Reply-To: <32767@nixpkgs.nixlore.dev>
References: <32767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32767#issuecomment-352280945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you used sandboxing (like you claim in details), the package wouldn't see `/usr/**` paths.
