From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling linux_latest fails with 'crossDrv' missing.
Date: Mon, 27 Mar 2017 23:12:57 +0000
Message-ID: <24388.c289613711@nixpkgs.nixlore.dev>
In-Reply-To: <24388@nixpkgs.nixlore.dev>
References: <24388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24388#issuecomment-289613711
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try just removing `.crossDrv` from that line. CrossDrv is now the default.
