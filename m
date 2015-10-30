From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: srtp crashes chromium 46.0.2490.71 (latest unstable)
Date: Fri, 30 Oct 2015 15:05:07 +0000
Message-ID: <10555.c152549786@nixpkgs.nixlore.dev>
In-Reply-To: <10555@nixpkgs.nixlore.dev>
References: <10555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10555#issuecomment-152549786
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems related: https://github.com/iridium-browser/iridium-browser/issues/52... I guess there might be some issue getting /dev/urandom from inside chromium's sandbox, see: https://code.google.com/p/chromium/issues/detail?id=328475 and https://chromium.googlesource.com/chromium/src/+/10eda64c1a5c673dcdca74fbb774f522dc253ad7
