From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyopenssl fails to build
Date: Fri, 03 Jan 2020 13:38:53 +0000
Message-ID: <76879.c570574321@nixpkgs.nixlore.dev>
In-Reply-To: <76879@nixpkgs.nixlore.dev>
References: <76879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76879#issuecomment-570574321
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thx for pinging me on this. Do you have an idea why this builds on hydra, but fails to build locally with a `OpenSSL.SSL.Error: [('SSL routines', 'tls_process_server_certificate', 'certificate verify failed')]`?
