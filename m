From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Fri, 20 Mar 2020 21:26:21 +0000
Message-ID: <82739.c601917645@nixpkgs.nixlore.dev>
In-Reply-To: <82739@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#issuecomment-601917645
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the instructions and it did work, thanks!
The only thing is that I was puzzled by the involvement of nixos containers. It took me a long time to understand that they are only there to work around the fact that the postgresql module only allows one postgresql cluster at once.
