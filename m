From: "andyholmes" <andyholmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 30 Dec 2018 19:51:38 +0000
Message-ID: <47059.c450582634@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-450582634
X-GitHub-Login: andyholmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar added `ssh-add` and `ssh-keygen` to meson options, as with the other binaries. `sshfs` still takes precedence over GVFS and these tools though.
