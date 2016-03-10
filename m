From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chrome segfault
Date: Thu, 10 Mar 2016 06:59:55 +0000
Message-ID: <13782.c194704143@nixpkgs.nixlore.dev>
In-Reply-To: <13782@nixpkgs.nixlore.dev>
References: <13782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13782#issuecomment-194704143
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, this looks like grep segfaults and therefore the return code != 0. Again, if I execute the launch script without the wrapper, it works just fine.
