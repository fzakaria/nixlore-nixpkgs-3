From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv tests seem to fail randomly on Darwin
Date: Thu, 09 Mar 2017 12:57:35 +0000
Message-ID: <23651.c285344337@nixpkgs.nixlore.dev>
In-Reply-To: <23651@nixpkgs.nixlore.dev>
References: <23651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23651#issuecomment-285344337
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I don't know what the right thing to do is here (I might poke at it if I'm feeling ambitious but no guarantees), but I also don't want a cached random failure breaking the binary cache for an indefinite period here, so I turned off the tests.
