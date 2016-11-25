From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZIP does not support timestamps before 1980
Date: Fri, 25 Nov 2016 16:02:01 +0000
Message-ID: <20716.c262986841@nixpkgs.nixlore.dev>
In-Reply-To: <20716@nixpkgs.nixlore.dev>
References: <20716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20716#issuecomment-262986841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See section 8.10.3.4 in the [Nixpkgs manual](http://nixos.org/nixpkgs/manual/). You need to unset `SOURCE_DATE_EPOCH`.
