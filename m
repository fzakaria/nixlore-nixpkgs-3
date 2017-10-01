From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoinarmory: build correctly from source, using *our* libs
Date: Sun, 01 Oct 2017 22:26:40 +0000
Message-ID: <29977.c333411481@nixpkgs.nixlore.dev>
In-Reply-To: <29977@nixpkgs.nixlore.dev>
References: <29977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29977#issuecomment-333411481
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The basics work. I haven't seen that fcgi version mismatch error on the console. I'm not sure what triggers it. The detection of the satoshis/byte fee measurement still doesn't work, but I have no idea if that's to do with libfcgi or not.
