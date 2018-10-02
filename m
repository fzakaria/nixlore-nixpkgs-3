From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Tue, 02 Oct 2018 20:08:22 +0000
Message-ID: <47500.c426412204@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426412204
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the configure script needs some fixing up (patchShebangs at least) in order to work with sandboxing on.
