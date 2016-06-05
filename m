From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Master builds failing No space left on device
Date: Sun, 05 Jun 2016 22:02:53 +0000
Message-ID: <15987.c223840596@nixpkgs.nixlore.dev>
In-Reply-To: <15987@nixpkgs.nixlore.dev>
References: <15987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15987#issuecomment-223840596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, probably not. AFAIK in the current setup the machine that does the evaluations stores none of the build results. The builds are performed by slaves that fetch and upload directly from/to Amazon S3.
