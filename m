From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package collisions
Date: Sat, 01 Aug 2015 18:29:34 +0000
Message-ID: <9080.c126943757@nixpkgs.nixlore.dev>
In-Reply-To: <9080@nixpkgs.nixlore.dev>
References: <9080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9080#issuecomment-126943757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some filenames are provided by multiple packages. If you specify more of the (directly or indirectly) it's unclear which should be chosen into the symlinked tree, so it warns you that it chooses essentially "randomly". Most people get some collisions, I think. Either you care or not.
