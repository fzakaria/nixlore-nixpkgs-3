From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between groovy LICENSE openjdk LICENSE
Date: Tue, 25 Oct 2016 22:23:48 +0000
Message-ID: <19872.c256195376@nixpkgs.nixlore.dev>
In-Reply-To: <19872@nixpkgs.nixlore.dev>
References: <19872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19872#issuecomment-256195376
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could make a pull request, where you delete LICENSE in both package, within `postInstall`.
