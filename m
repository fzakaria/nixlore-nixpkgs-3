From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom is broken after update (channel 18.09 AND unstable)
Date: Wed, 09 Jan 2019 18:37:12 +0000
Message-ID: <52498.c452807293@nixpkgs.nixlore.dev>
In-Reply-To: <52498@nixpkgs.nixlore.dev>
References: <52498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52498#issuecomment-452807293
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eethann I see I missed the star after ~/.cache/qml*. please try (re)moving all cache directories that are named after qt, qml, zoom. I had the same issue several times now and this has always helped. 

Alternatively, you could check with a new user on Linux, that won't have any local caches
