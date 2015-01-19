From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an attribute for 32-bit apulse
Date: Mon, 19 Jan 2015 09:39:39 +0000
Message-ID: <5841.c70467108@nixpkgs.nixlore.dev>
In-Reply-To: <5841@nixpkgs.nixlore.dev>
References: <5841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5841#issuecomment-70467108
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should clutter the namespace with i686 variants. There's `pkgsi686Linux` for that, so you should already have `pkgsi686Linux.apulse` for free.
