From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing meld and leafpad results in conflicts
Date: Sat, 28 Feb 2015 07:07:35 +0000
Message-ID: <6595.c76514754@nixpkgs.nixlore.dev>
In-Reply-To: <6595@nixpkgs.nixlore.dev>
References: <6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6595#issuecomment-76514754
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `icon-theme.cache` files should be auto-deleted after bf521d7b55. @lethalman, maybe solve `gschemas.compiled` in a similar way?
