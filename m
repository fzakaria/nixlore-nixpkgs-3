From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages broken with ghcjs80
Date: Tue, 26 Jun 2018 20:09:54 +0000
Message-ID: <42617.c400445365@nixpkgs.nixlore.dev>
In-Reply-To: <42617@nixpkgs.nixlore.dev>
References: <42617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42617#issuecomment-400445365
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks for reminding me. I think I will have a better fix soon. I think we just need to make ghcjs use $out/lib instead of $out/libexec.
