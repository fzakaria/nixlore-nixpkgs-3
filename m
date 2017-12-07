From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: puredata sound via alsa is broken
Date: Thu, 07 Dec 2017 11:08:17 +0000
Message-ID: <32407.c349936249@nixpkgs.nixlore.dev>
In-Reply-To: <32407@nixpkgs.nixlore.dev>
References: <32407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32407#issuecomment-349936249
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that I have no full-duplex audio HW, and thus deeded to pass ``-noadsc``.
