From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Mon, 18 Jan 2016 07:48:24 +0000
Message-ID: <8486.c172453696@nixpkgs.nixlore.dev>
In-Reply-To: <8486@nixpkgs.nixlore.dev>
References: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-172453696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the point of `$SSL_CERT_FILE` is that you can easily override it globally when on non-NixOS with different default location of the file.
