From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 26 Sep 2016 10:18:06 +0000
Message-ID: <18973.c249532609@nixpkgs.nixlore.dev>
In-Reply-To: <18973@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#issuecomment-249532609
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to use our own, custom system service unit files, because in NixOS we cannot have system services like `syncthing@user.service`, at least for the time being, right?

In any case, I think there is no need to do all the work for units at `etc/systemd/system`, people might get confused.
