From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv tests seem to fail randomly on Darwin
Date: Wed, 08 Mar 2017 21:11:49 +0000
Message-ID: <23651.c285170530@nixpkgs.nixlore.dev>
In-Reply-To: <23651@nixpkgs.nixlore.dev>
References: <23651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23651#issuecomment-285170530
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a lot of things depend transitively on libuv, so it failing randomly means we get no darwin binary cache for lots of useful things.
