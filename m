From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox has broken U2F support
Date: Thu, 19 Apr 2018 06:47:13 +0000
Message-ID: <34747.c382628792@nixpkgs.nixlore.dev>
In-Reply-To: <34747@nixpkgs.nixlore.dev>
References: <34747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34747#issuecomment-382628792
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not working for me (`18.03`). I've tried both `hardware.u2f.enable = true;` and adding the `udev` packages as above. I've also confirmed that this _works_ with google chrome.

Does anyone know what's going on?
