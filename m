From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pylibftdi: point to correct libusb library
Date: Sat, 02 May 2020 17:35:51 +0000
Message-ID: <86602.c622988470@nixpkgs.nixlore.dev>
In-Reply-To: <86602@nixpkgs.nixlore.dev>
References: <86602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86602#issuecomment-622988470
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added another commit removing the httpserver dependency. This is only used in an example and prevents pylibftdi from working with python2.
