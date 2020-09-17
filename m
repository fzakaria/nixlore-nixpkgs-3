From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: Use a different GDK_PIXBUF_MODULE_FILE environment variable on 32-bit and 64-bit systems.
Date: Thu, 17 Sep 2020 18:54:26 +0000
Message-ID: <60254.c694432446@nixpkgs.nixlore.dev>
In-Reply-To: <60254@nixpkgs.nixlore.dev>
References: <60254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60254#issuecomment-694432446
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should do something like cc-wrapper's "suffix salt" to support multiple platforms more thoroughly than just `64` vs `32` CC @matthewbauer
