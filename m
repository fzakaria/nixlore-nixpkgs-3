From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf fails in chromium 56 build with widevine plugin
Date: Tue, 14 Feb 2017 12:38:08 +0000
Message-ID: <22333.c279696598@nixpkgs.nixlore.dev>
In-Reply-To: <22333@nixpkgs.nixlore.dev>
References: <22333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22333#issuecomment-279696598
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`readelf -d` shows `libwidevinecdm.so` to not have a RUNPATH header, maybe the failure is caused by that?
