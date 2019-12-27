From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GTX 980 "(EE) No devices detected"
Date: Fri, 27 Dec 2019 09:53:48 +0000
Message-ID: <76569.c569235402@nixpkgs.nixlore.dev>
In-Reply-To: <76569@nixpkgs.nixlore.dev>
References: <76569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76569#issuecomment-569235402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd try just `[ "nvidia" ]` as the driver set.  IIRC we don't have good support for drivers from multiple packages _at once_.  I looked at our driver version's changelog, and your card is explicitly listed as supported.
