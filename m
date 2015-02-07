From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sat, 07 Feb 2015 19:35:41 +0000
Message-ID: <6211.c73379212@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73379212
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat are you saying that fetchurl doesn't validate the certificates? I know that, transport wise, you only care about the strength and validity of the hash but I thought that, it seems in error, you could at least use HTTPS for mitm detection.
