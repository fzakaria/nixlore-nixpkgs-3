From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Thu, 18 May 2017 14:48:35 +0000
Message-ID: <25023.c302426966@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-302426966
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbasso No, it wasn't set by `services.xserver.dpi`. I think GTK overrides fontconfig settings. Anyway see #25892 -- this patch can already be useful to you but before merging it I want to discuss merging those two settings.
