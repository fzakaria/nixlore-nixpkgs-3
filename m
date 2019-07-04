From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: update build config
Date: Thu, 04 Jul 2019 07:02:53 +0000
Message-ID: <64241.c508365386@nixpkgs.nixlore.dev>
In-Reply-To: <64241@nixpkgs.nixlore.dev>
References: <64241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64241#issuecomment-508365386
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need replace `preConfigure = ''` to `preConfigure =  optionalString (!stdenv.isDarwin) ''` ?
