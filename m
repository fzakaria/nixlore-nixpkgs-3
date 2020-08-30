From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: remove (has been archived upstream)
Date: Sun, 30 Aug 2020 19:06:33 +0000
Message-ID: <89040.c683457904@nixpkgs.nixlore.dev>
In-Reply-To: <89040@nixpkgs.nixlore.dev>
References: <89040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89040#issuecomment-683457904
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry I have deleted it without a review :(

The situation now is that deepin is replacing its applications by new ones and the old ones are not being developed anymore.

Most of deepin packages in nixpkgs are more than one year old and they are getting **broken**. Fixing them would mean updating to the new versions. But the new versions released by upstream focus on new implmentations, using a new design and they are still buggy.

It seems that packaging deepin desktop and applications has become impracticable now, as discussed [here](https://github.com/NixOS/nixpkgs/issues/94870), and there is a [PR](https://github.com/NixOS/nixpkgs/pull/96610) to remove them.
