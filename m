From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The new NIX_SSL_CERT_FILE changes break terraform (and probably other go projects) on Darwin
Date: Mon, 20 Mar 2017 14:54:36 +0000
Message-ID: <24124.c287784175@nixpkgs.nixlore.dev>
In-Reply-To: <24124@nixpkgs.nixlore.dev>
References: <24124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24124#issuecomment-287784175
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it's not as tricky as I thought since crypto/x509 doesn't usually get vendored. Let's just hope that we never have to patch anything less central 😁
