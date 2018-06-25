From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDK_PIXBUF_MODULE_FILE should not be set in DE modules (KDE, Xfce)
Date: Mon, 25 Jun 2018 12:50:06 +0000
Message-ID: <33231.c399940186@nixpkgs.nixlore.dev>
In-Reply-To: <33231@nixpkgs.nixlore.dev>
References: <33231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33231#issuecomment-399940186
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have developed a solution in pull request https://github.com/NixOS/nixpkgs/pull/42562. The change is against master but applies cleanly to 18.03. With this I can successfully enable Xfce and Plasma at the same time, and run Thunar from a Plasma session.
