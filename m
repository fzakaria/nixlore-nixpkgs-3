From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-polkit-agent: set plugins dir from environment variable
Date: Sat, 11 May 2019 13:30:23 +0000
Message-ID: <59941.c491511325@nixpkgs.nixlore.dev>
In-Reply-To: <59941@nixpkgs.nixlore.dev>
References: <59941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59941#issuecomment-491511325
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified the patch so that the environment variable may be a list of directories to look for plugins. This is much more flexible and will facilitate wrapping.
