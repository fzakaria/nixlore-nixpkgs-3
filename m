From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Mon, 25 Jul 2016 19:50:01 +0000
Message-ID: <10597.c235063778@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-235063778
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually why don't we patch .py files to use hard coded [absolute imports](https://stackoverflow.com/questions/67631/how-to-import-a-module-given-the-full-path)? This would be more consistent with the RPATH approach of regular shared libraries and binaries.
