From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kill SSL_CERT_FILE (aka fix openssl/curl config)
Date: Mon, 01 Feb 2016 16:30:45 +0000
Message-ID: <12748.c178057248@nixpkgs.nixlore.dev>
In-Reply-To: <12748@nixpkgs.nixlore.dev>
References: <12748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12748#issuecomment-178057248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a mass-rebuild config change isn't very good for non-NixOS Linux systems (for Darwin it would be probably fine). I thought we would still honor SSL_CERT_FILE (or a similar variable) and leave it undefined on NixOS.
