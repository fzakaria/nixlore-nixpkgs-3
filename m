From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does it make sense for propagatedBuildInputs to get written out in fixupPhase?
Date: Sat, 27 Dec 2014 20:27:33 +0000
Message-ID: <5483.c68189272@nixpkgs.nixlore.dev>
In-Reply-To: <5483@nixpkgs.nixlore.dev>
References: <5483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5483#issuecomment-68189272
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was building something fairly trivial, to extract headers and put them in a folder, so I wasn't aware that I'd need a fixup. I was just enabling a couple of phases (unpack and install)

It mostly just seems counterintuitive for fixup to be doing that though.
