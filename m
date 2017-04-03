From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo broken on 17.03
Date: Mon, 03 Apr 2017 18:39:25 +0000
Message-ID: <24541.c291234309@nixpkgs.nixlore.dev>
In-Reply-To: <24541@nixpkgs.nixlore.dev>
References: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541#issuecomment-291234309
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rydnr You might want to mention to upstream that the problem seems to be related to compiling the VM with the GCC option `-fPIC`. I am not sure if this is supposed to be supported with Pharo or not.
