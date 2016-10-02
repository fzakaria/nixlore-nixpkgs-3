From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sun, 02 Oct 2016 18:12:57 +0000
Message-ID: <19167.c250985794@nixpkgs.nixlore.dev>
In-Reply-To: <19167@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#issuecomment-250985794
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that applications should use system settings where possible. Btw now that gtk support is enabled am not sure that the infinality patch is needed if font rendering is provided by gtk. The infinality patch I believe make java use system defaults for font rendering, I don't know how to check if the DPI match.
I don't know what is best but the options you linked too can also be set by a wrapper.
