From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: update to 227
Date: Wed, 04 Nov 2015 14:40:28 +0000
Message-ID: <6671.c153747149@nixpkgs.nixlore.dev>
In-Reply-To: <6671@nixpkgs.nixlore.dev>
References: <6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6671#issuecomment-153747149
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd 227 is now in staging. This will probably break some packages that need libgudev, but the fix is trivial (add `libgudev` to `buildInputs`).
