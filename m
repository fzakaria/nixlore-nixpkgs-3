From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picat: 1.9 -> 2.7
Date: Sat, 09 Nov 2019 04:43:35 +0000
Message-ID: <73068.r314540863@nixpkgs.nixlore.dev>
In-Reply-To: <73068@nixpkgs.nixlore.dev>
References: <73068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73068#pullrequestreview-314540863
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, need to edit meta.platforms to be `platforms.unix;` for it to attempt to build darwin
