From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sun, 06 Mar 2016 14:17:50 +0000
Message-ID: <13667.c192895144@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192895144
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we'll do with `gnome-keyring` which is marked as runtime depenceny when we use `libsecret` features in this package? I think it's too intrusive as runtime dep, brings whole GTK3 stack and some background services to manage your keyrings (who even used it?), etc etc.
