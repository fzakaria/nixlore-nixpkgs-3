From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 02 Apr 2020 05:49:49 +0000
Message-ID: <83618.c607635155@nixpkgs.nixlore.dev>
In-Reply-To: <83618@nixpkgs.nixlore.dev>
References: <83618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83618#issuecomment-607635155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 59281f742a0ce8def71be3576129b4178ec579bb `libusb-compat` (`libusb` attribute) no longer propagates `libusb1`, which breaks some packages that use incorrect one.
