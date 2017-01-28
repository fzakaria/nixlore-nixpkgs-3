From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Termite broken
Date: Sat, 28 Jan 2017 00:09:31 +0000
Message-ID: <22026.c275808036@nixpkgs.nixlore.dev>
In-Reply-To: <22026@nixpkgs.nixlore.dev>
References: <22026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22026#issuecomment-275808036
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I fixed the errors you found during compilation and submitted a PR to upstream VTE. As the changes may take a while to propagate down into vte-ng, I added them as patches to the vte-ng package, which is now used to compile termite.
