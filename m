From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pxelinux doesn't support UEFI
Date: Thu, 07 Jun 2018 07:36:16 +0000
Message-ID: <41403.c395323042@nixpkgs.nixlore.dev>
In-Reply-To: <41403@nixpkgs.nixlore.dev>
References: <41403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41403#issuecomment-395323042
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The image is using pxelinux.0 instead of lpxelinux.0 it seems and you need lpxelinux for HTTP support so maybe that's what is going on.
