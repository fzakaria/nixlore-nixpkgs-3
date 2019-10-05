From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utsushi: 3.57.0 -> 3.59.2
Date: Sat, 05 Oct 2019 10:59:36 +0000
Message-ID: <70160.c538639744@nixpkgs.nixlore.dev>
In-Reply-To: <70160@nixpkgs.nixlore.dev>
References: <70160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70160#issuecomment-538639744
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching is required for imagemagick because otherwise *all* programes using libsane should be wrapped as well, which is not possible. So please revert to using patches.
