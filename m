From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox tries to set itself as a default browser on every run
Date: Thu, 30 Sep 2021 23:14:54 +0000
Message-ID: <65679.c931769680@nixpkgs.nixlore.dev>
In-Reply-To: <65679@nixpkgs.nixlore.dev>
References: <65679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65679#issuecomment-931769680
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stupid workaround for lazy home-manager users:
add `"browser.shell.checkDefaultBrowser" = false;` to `programs.firefox.profiles.<name>.settings`.
