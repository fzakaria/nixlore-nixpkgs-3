From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: keep wrapper's WM_CLASS consistent with unwrapped binary
Date: Sun, 14 Oct 2018 06:03:06 +0000
Message-ID: <44909.c429599257@nixpkgs.nixlore.dev>
In-Reply-To: <44909@nixpkgs.nixlore.dev>
References: <44909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44909#issuecomment-429599257
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `share/applications/org.pwmt.zathura.desktop`, they set `Name=Zathura` and `Exec=zathura`. In `main.c`, they call `g_option_context_parse()`: https://git.pwmt.org/pwmt/zathura/blob/master/zathura/main.c#L170-176. Is it not sufficient?
