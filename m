From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ssh: cp: cannot stat '/etc/secrets/initrd/ssh_host_ed25519_key': No such file or directory
Date: Sat, 11 Apr 2020 15:06:19 +0000
Message-ID: <84976.c612441640@nixpkgs.nixlore.dev>
In-Reply-To: <84976@nixpkgs.nixlore.dev>
References: <84976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84976#issuecomment-612441640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `hostKeys = [ /root/initrd-openssh-key ];`.
