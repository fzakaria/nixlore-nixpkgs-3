From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torcs,nvidia -- libGL error: unable to load driver: swrast_dri.so
Date: Tue, 24 Oct 2017 07:55:34 +0000
Message-ID: <30749.c338906073@nixpkgs.nixlore.dev>
In-Reply-To: <30749@nixpkgs.nixlore.dev>
References: <30749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30749#issuecomment-338906073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapping with mesa path in the expression only makes things worse.  I would certainly remove it.  The OS is who should be adding libGL into LD_LIBRARY_PATH.
