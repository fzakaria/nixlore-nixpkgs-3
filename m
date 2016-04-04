From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Mon, 04 Apr 2016 15:21:26 +0000
Message-ID: <14417.c205346357@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-205346357
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the upstream reaction to this patch, I wonder why won't we just patch our default paths into GTK instead? So it would expect IM cache in `/etc/gtk-*/immodules.cache`, have data prefix `/var/lib/current-system/sw` etc. by default.  What would the disadvantages be?
