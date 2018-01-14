From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: Support creating EFI images
Date: Sun, 14 Jan 2018 21:16:13 +0000
Message-ID: <32618.c357543140@nixpkgs.nixlore.dev>
In-Reply-To: <32618@nixpkgs.nixlore.dev>
References: <32618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32618#issuecomment-357543140
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally updated to the three-value enum. Need to do some testing that I didn't break something else.

Edit: At least the latest variant can build the OVA & EC2 image.
