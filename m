From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-video-ati: Update to 7.3.0.
Date: Thu, 27 Mar 2014 21:18:36 +0000
Message-ID: <1969.c38861990@nixpkgs.nixlore.dev>
In-Reply-To: <1969@nixpkgs.nixlore.dev>
References: <1969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1969#issuecomment-38861990
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just having videoDrivers = [ "ati" ]; should be enough, and try some glxgears, for example.
