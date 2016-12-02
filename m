From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Fri, 02 Dec 2016 02:52:53 +0000
Message-ID: <20843.c264360264@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264360264
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts This is an error I saw a few weeks ago when trying to build ntp with libressl. Do you maybe have an override for openssl in your packageOverrides?
