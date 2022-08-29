From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Mon, 29 Aug 2022 10:29:55 +0000
Message-ID: <32580.c1230099765@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-1230099765
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm glad I discovered this issue, I was having a problem developing an app using tauri, and it uses webkitgk on linux, and it wasn't displaying the webpage with react, passing `WEBKIT_DISABLE_COMPOSITING_MODE=1 yarn tauri dev` it worked

This is a beautiful workaround that, despite displaying the web pages, everything is extremely laggy: scrolling pages, css animations, etc.
