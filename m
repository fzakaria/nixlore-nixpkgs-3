From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Wed, 26 Sep 2018 13:53:01 +0000
Message-ID: <47173.c424723571@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-424723571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://www.freedesktop.org/wiki/Specifications/, we need at least [`sounds`](http://0pointer.de/public/sound-theme-spec.html#sound_lookup) and [`metainfo`](https://www.freedesktop.org/software/appstream/docs/sect-Metadata-Application.html) modules. [`color`](https://www.openicc.org/index.php%3Ftitle=OpenIccDirectoryProposal.html) might be also nice.
