From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sat, 07 Feb 2015 18:14:28 +0000
Message-ID: <6211.c73375711@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73375711
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo: I didn't notice the http(s) issue, but it doesn't really matter, as our fetchurl uses insecure connection anyway IIRC. (The hash is known, so the way of obtaining the file doesn't matter.)
