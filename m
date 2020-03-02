From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Mon, 02 Mar 2020 07:41:58 +0000
Message-ID: <81365.c593263831@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593263831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unless they implement the recommended approach of [trying both protocols in parallel](https://tools.ietf.org/html/rfc8305) with preference to IPv6.
