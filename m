From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: option for geolocation support
Date: Mon, 23 Dec 2019 13:09:36 +0000
Message-ID: <76200.c568470805@nixpkgs.nixlore.dev>
In-Reply-To: <76200@nixpkgs.nixlore.dev>
References: <76200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76200#issuecomment-568470805
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I misunderstood, the GeoLite2 databases (which Matomo uses) are *not* outdated. However starting next year the current download mechanism will not work and registration will be required in order to download it: https://blog.maxmind.com/2019/12/18/significant-changes-to-accessing-and-using-geolite2-databases/

(sure, it's a free service and I can somewhat follow the reasoning in the blog post, but still my mind is blown by the fact that solution to privacy concerns is to ... collect more private data?)
