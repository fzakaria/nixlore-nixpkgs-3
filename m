From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.19 -> 0.23.20
Date: Sat, 22 Feb 2020 11:06:21 +0000
Message-ID: <80698.c589945447@nixpkgs.nixlore.dev>
In-Reply-To: <80698@nixpkgs.nixlore.dev>
References: <80698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80698#issuecomment-589945447
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this bug also impact online features of the flatpak version of steam, see https://github.com/flathub/com.valvesoftware.Steam/issues/526

> [0222/110531.254631:ERROR:cert_verify_proc_nss.cc(969)] CERT_PKIXVerifyCert for store.steampowered.com failed err=-8179
> [0222/110531.255073:ERROR:ssl_client_socket_impl.cc(941)] handshake failed; returned -1, SSL error code 1, net_error -202
