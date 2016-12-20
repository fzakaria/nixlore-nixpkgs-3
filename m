From: "ibrahimsag" <ibrahimsag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker network / socket issues
Date: Tue, 20 Dec 2016 12:24:55 +0000
Message-ID: <11478.c268230697@nixpkgs.nixlore.dev>
In-Reply-To: <11478@nixpkgs.nixlore.dev>
References: <11478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-268230697
X-GitHub-Login: ibrahimsag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've solved this by `systemctl restart docker.socket`. we can close this issue then.
