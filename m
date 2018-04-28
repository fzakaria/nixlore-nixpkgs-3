From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM wayland improvements
Date: Sat, 28 Apr 2018 21:28:50 +0000
Message-ID: <39615.c385206665@nixpkgs.nixlore.dev>
In-Reply-To: <39615@nixpkgs.nixlore.dev>
References: <39615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39615#issuecomment-385206665
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as expected in a VM. When running it on my usual config and hardware I had to do `sudo systemctl restart display-manager.service` to get things going (gdm had started on tty7 according to `logitctl`, but switiching to it manually hung the whole system for some reason).
