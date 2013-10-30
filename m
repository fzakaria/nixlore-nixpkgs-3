From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: avoid -lgcc_s on darwin
Date: Wed, 30 Oct 2013 19:44:24 +0000
Message-ID: <1151.c27432117@nixpkgs.nixlore.dev>
In-Reply-To: <1151@nixpkgs.nixlore.dev>
References: <1151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1151#issuecomment-27432117
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be best if we could patch gcc at configure-time to always link those libs iff they are needed.
