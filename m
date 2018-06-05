From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s-tar causes evaluation errors
Date: Tue, 05 Jun 2018 11:51:17 +0000
Message-ID: <41479.c394680711@nixpkgs.nixlore.dev>
In-Reply-To: <41479@nixpkgs.nixlore.dev>
References: <41479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41479#issuecomment-394680711
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it used `callPackages` instead of `callPackage`. Don't know why that produces this error.
Fixed in f44c16401e71aac01028a75f46bd52480f9b49b0
