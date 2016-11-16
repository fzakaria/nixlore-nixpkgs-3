From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 16 Nov 2016 20:52:19 +0000
Message-ID: <20471.c261067994@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261067994
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by 'downloads files from the internet' ? Shouldn't that be impossible from a chrooted build?

Should `-j 1` matter given that everything should be in the cache provided from inside the qemu VM so nothing should be built?

I just ran the exact command you provided and it took 3m22s (I'm on c859ea0).
