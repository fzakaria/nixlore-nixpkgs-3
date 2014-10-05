From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A simple ADC downloader for upcoming darwin goodness
Date: Sun, 05 Oct 2014 02:47:12 +0000
Message-ID: <4327.c57924891@nixpkgs.nixlore.dev>
In-Reply-To: <4327@nixpkgs.nixlore.dev>
References: <4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4327#issuecomment-57924891
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's a solution to get this behavior? It's an integral part of the pure stdenv we're building for Darwin.

> On Oct 4, 2014, at 20:15, Eelco Dolstra notifications@github.com wrote:
> 
> I don't think this is a good idea. Packages in Nixpkgs must be installable automatically, and functions like fetchadc break that.
> 
> —
> Reply to this email directly or view it on GitHub.
