From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 11 Jul 2018 13:30:42 +0000
Message-ID: <42986.c404169636@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-404169636
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`udp_multicast_join6` test seems to have been not completely reliable: https://github.com/libuv/libuv/issues/1206, https://github.com/libuv/libuv/pull/1753#issuecomment-367645501. Feel free to add it to the `toDisable` list on staging.
