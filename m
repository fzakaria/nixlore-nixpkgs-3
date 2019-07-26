From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder fails when fwupd is present
Date: Fri, 26 Jul 2019 12:25:43 +0000
Message-ID: <47640.c515430557@nixpkgs.nixlore.dev>
In-Reply-To: <47640@nixpkgs.nixlore.dev>
References: <47640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47640#issuecomment-515430557
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is also broken on 19.03. I added https://github.com/NixOS/nixpkgs/pull/65414 to fix it. Could you please take a look?
