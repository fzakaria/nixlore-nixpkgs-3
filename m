From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell: add missing python3 deps for gnome-shell-extension-tool
Date: Fri, 15 Apr 2016 13:14:01 +0000
Message-ID: <14716.c210460203@nixpkgs.nixlore.dev>
In-Reply-To: <14716@nixpkgs.nixlore.dev>
References: <14716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14716#issuecomment-210460203
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works like this. I'm trying to remove the line `--prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"` because I'm not sure if it's necessary.
