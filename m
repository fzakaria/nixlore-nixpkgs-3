From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: avoid -lgcc_s on darwin
Date: Wed, 30 Oct 2013 19:35:35 +0000
Message-ID: <1151.c27431421@nixpkgs.nixlore.dev>
In-Reply-To: <1151@nixpkgs.nixlore.dev>
References: <1151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1151#issuecomment-27431421
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like we need a more generic way to handle this. maybe add a gcc 
property that evaluates to proper ld flags to link/not link against this lib?
