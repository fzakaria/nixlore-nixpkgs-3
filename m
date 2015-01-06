From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mavericks cannot bootstrap due to missing curl dependencies
Date: Tue, 06 Jan 2015 15:42:57 +0000
Message-ID: <5606.c68881763@nixpkgs.nixlore.dev>
In-Reply-To: <5606@nixpkgs.nixlore.dev>
References: <5606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5606#issuecomment-68881763
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe not `zlibSupport`, but one of those `*Support` flags is missing a needed dependency.
