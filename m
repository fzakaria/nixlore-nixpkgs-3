From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree not working with Asus R9 280X
Date: Tue, 10 Jun 2014 09:29:11 +0000
Message-ID: <2803.c45592346@nixpkgs.nixlore.dev>
In-Reply-To: <2803@nixpkgs.nixlore.dev>
References: <2803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2803#issuecomment-45592346
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't read the logs you sent me, but in your place I would try using the 3.14 or 3.15 kernel first, as newer GPUs often need newer kernels (and Ubuntu has newer than our default, maybe even with backported patches).
