From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use libvpx-git on Darwin
Date: Fri, 03 Apr 2015 19:56:58 +0000
Message-ID: <7156.c89406464@nixpkgs.nixlore.dev>
In-Reply-To: <7156@nixpkgs.nixlore.dev>
References: <7156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7156#issuecomment-89406464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm incompetent in darwin matters. But as was said, in general, if something depending on libvpx fails due to API changes, it's better than failing all depending stuff because of libvpx itself failing.
