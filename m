From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskel: error build package insert-ordered-containers and uri-bytestring
Date: Mon, 14 Jan 2019 17:28:21 +0000
Message-ID: <53067.c454089800@nixpkgs.nixlore.dev>
In-Reply-To: <53067@nixpkgs.nixlore.dev>
References: <53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53067#issuecomment-454089800
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this would have been addressed with 2534ddd and I was waiting for a new build of master but it didn't seem to resolve the issue. Looking at the commit with more context it seems to only be for pandoc.

Currently this is still broken after a successful build of trunk-combined. Would this same approach work with insert-order-containers it doesn't seem like there is any movement to fix the package on hackage.

With a break before the end of the year and this issue I can't been able to update my machine for more than a month, is there a way I can fix it locally as well? With an overlay or something like that?
