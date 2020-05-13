From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libblockdev errors in journal
Date: Wed, 13 May 2020 21:19:19 +0000
Message-ID: <43989.c628251533@nixpkgs.nixlore.dev>
In-Reply-To: <43989@nixpkgs.nixlore.dev>
References: <43989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43989#issuecomment-628251533
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default path is defined [here](https://github.com/storaged-project/libblockdev/blob/e9229edfc454e76cb52fc14be0cddff7daf4b85c/src/lib/blockdev.c.in#L46) and used [there](https://github.com/storaged-project/libblockdev/blob/e9229edfc454e76cb52fc14be0cddff7daf4b85c/src/lib/blockdev.c.in#L106-L115).
