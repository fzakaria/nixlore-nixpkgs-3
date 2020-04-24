From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] make libusb1 dependencies explicit
Date: Fri, 24 Apr 2020 22:16:23 +0000
Message-ID: <85965.c619261571@nixpkgs.nixlore.dev>
In-Reply-To: <85965@nixpkgs.nixlore.dev>
References: <85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85965#issuecomment-619261571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we wanted to rename `libusb` → `libusb-compat` and `libusb1` → `libusb` to reduce the fallback from https://github.com/NixOS/nixpkgs/pull/82944.
