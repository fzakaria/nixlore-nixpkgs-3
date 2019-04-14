From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 01:15:26 +0000
Message-ID: <59427.c482909416@nixpkgs.nixlore.dev>
In-Reply-To: <59427@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#issuecomment-482909416
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  @worldofpeace Hmm, the license file https://github.com/libimobiledevice/idevicerestore/blob/8a882038b2b1e022fbd19eaf8bea51006a373c06/COPYING says LGPL v3.

> What do we do when files in the upstream projects have different per-file licenses? Also, given that the one you linked says or (at your option) any later version, isn't it still accurate to use license = licenses.lgpl3?

I feel that the `license` meta attribute is not supposed to represent a preference at our discretion but to just tell us the license exactly as it's specified. Usually the license in the code is the same for every file. (yet to have checked)

So I think `lgpl21Plus` is most accurate. But it's not that important given the parameters set.
