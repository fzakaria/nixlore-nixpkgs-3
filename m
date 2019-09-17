From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: fixing nc for version>=2.9
Date: Tue, 17 Sep 2019 20:47:59 +0000
Message-ID: <68387.c532395536@nixpkgs.nixlore.dev>
In-Reply-To: <68387@nixpkgs.nixlore.dev>
References: <68387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68387#issuecomment-532395536
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using `cacert` here is probably correct as outlined in #68456. Feel free to squash this, or I can squash it upon actually doing the merge.

/cc @fpletz any feedback would be appreciated, but otherwise I think this seems OK?
