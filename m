From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Wed, 26 Jun 2019 17:23:44 +0000
Message-ID: <62869.c505969043@nixpkgs.nixlore.dev>
In-Reply-To: <62869@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#issuecomment-505969043
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Anyway it looks like a slightly different change to vulkan-loader will be merged - we'll need to set `-DSYSCONFDIR=` instead of `-DCUSTOM_SEARCH_PATH`.
