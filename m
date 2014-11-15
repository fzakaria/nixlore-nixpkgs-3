From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sat, 15 Nov 2014 17:22:27 +0000
Message-ID: <4990.c63180111@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-63180111
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would fail to set proper password if I use commented out version of `passwordFile`.
