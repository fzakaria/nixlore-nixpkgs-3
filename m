From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.vcard: init at 0.13.0
Date: Wed, 21 Aug 2019 08:16:58 +0000
Message-ID: <66738.c523350013@nixpkgs.nixlore.dev>
In-Reply-To: <66738@nixpkgs.nixlore.dev>
References: <66738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66738#issuecomment-523350013
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] I can't really test it as I have no idea what a vcard is

[RFC 2426](https://tools.ietf.org/html/rfc2426). Unfortunately the standard is in part ambiguous and self-contradictory, and it's really hard to find valid examples in the wild – even the examples given in section 7 *of the RFC* are invalid - they are missing the mandatory `N` property.
