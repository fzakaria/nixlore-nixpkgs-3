From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird fontforge dependency in NixOS headless image
Date: Sat, 13 Jun 2015 16:11:19 +0000
Message-ID: <8301.c111725779@nixpkgs.nixlore.dev>
In-Reply-To: <8301@nixpkgs.nixlore.dev>
References: <8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8301#issuecomment-111725779
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, building from source is preferred in nixpkgs. We have binary cache for getting binaries. In case of data-like stuff as fonts, however, I'm not certain at all.
