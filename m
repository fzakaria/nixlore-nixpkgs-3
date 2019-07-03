From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netsurf: broken functionality
Date: Wed, 03 Jul 2019 14:58:19 +0000
Message-ID: <54506.c508129968@nixpkgs.nixlore.dev>
In-Reply-To: <54506@nixpkgs.nixlore.dev>
References: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506#issuecomment-508129968
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have sixel support patched into ST so it should work using the framebuffer build. I tested #54610 in ST and the Linux console and it ended up working with some problems already mentioned in the PR.
