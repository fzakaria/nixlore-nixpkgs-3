From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: depend on libwebp to fix linker failure
Date: Thu, 02 Jun 2016 12:16:31 +0000
Message-ID: <15888.c223274155@nixpkgs.nixlore.dev>
In-Reply-To: <15888@nixpkgs.nixlore.dev>
References: <15888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15888#issuecomment-223274155
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we simply add `libwebp` to `gd`'s propagated inputs, I think other optional library for `gd`'s supporting for more formats should also be added (`libjpeg`, `libpng`, `libXpm`) to propagated inputs. I think this is a good idea since those formats (optional libraries) are commonly used.
