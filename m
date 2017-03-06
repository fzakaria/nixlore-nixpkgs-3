From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Mon, 06 Mar 2017 14:11:59 +0000
Message-ID: <22498.c284406169@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-284406169
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another example here is `JAVA_HOME`. I had someone get quite confused that `java` was in the `PATH`, but `JAVA_HOME` was unset. If you just use `nix-shell -p jre` you get a proper `JAVA_HOME` in your environment (err, on some platforms; see #23557).
