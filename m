From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Mon, 20 Sep 2021 09:55:20 +0000
Message-ID: <59863.c922780492@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-922780492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other way I can see (that haven't been mentioned) is to use kernel that's not latest upstream but a bit older which hopefully has such issues resolved (also nvidia is often reported).  But that seems too complicated to me; arguably I don't personally care for those cases prone to breaking.
