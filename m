From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for certificate-transparency
Date: Fri, 27 Nov 2015 11:20:35 +0000
Message-ID: <11122.c160118219@nixpkgs.nixlore.dev>
In-Reply-To: <11122@nixpkgs.nixlore.dev>
References: <11122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11122#issuecomment-160118219
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question I have: this derivation seems to build something which has a runtime dependency on gcc. I'm not sure why. Maybe something to do with protobuf?
