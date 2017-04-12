From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No cursor themes in Xfce
Date: Wed, 12 Apr 2017 14:39:44 +0000
Message-ID: <21442.c293598639@nixpkgs.nixlore.dev>
In-Reply-To: <21442@nixpkgs.nixlore.dev>
References: <21442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21442#issuecomment-293598639
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `environment.sessionVariables.GTK_PATH = "${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0";` in conjunction with @ambrop72's two lines has fixed this issue for me.
