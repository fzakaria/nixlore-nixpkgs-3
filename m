From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Tue, 03 Dec 2019 20:38:37 +0000
Message-ID: <74927.c561346791@nixpkgs.nixlore.dev>
In-Reply-To: <74927@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#issuecomment-561346791
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating bitwarden_rs! I have not yet tested the changes myself, but I have looked over the code changes and they look good to me. However what are the implications on the [corresponding bitwarden_rs module](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/security/bitwarden_rs)? Doesn't the backup script and its service `PATH` need to change depending on the database backend used?
