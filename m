From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttable: update from 0.7.2 to 0.8.1
Date: Mon, 01 Feb 2016 15:37:32 +0000
Message-ID: <12732.c178027381@nixpkgs.nixlore.dev>
In-Reply-To: <12732@nixpkgs.nixlore.dev>
References: <12732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12732#issuecomment-178027381
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matejc that was the case with previous version of lighttable expression. As now the `light` script is used instead of wrapper, we can use it's feature to set link

extract from https://github.com/LightTable/LightTable/blob/master/deploy/platform/linux/light

```
ln -snf "${folder}/${LIBUDEV_1}" "${HERE}/${LIBUDEV_0}"
```

but that's a very minor complain, current solution works nice
