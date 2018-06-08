From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cups-not-found_-_"error:_cannot_download_cups-2?= =?utf-8?q?.2.6-source.tar.gz_fro=E2=80=A6?=
Date: Fri, 08 Jun 2018 22:01:09 +0000
Message-ID: <41707.c395903558@nixpkgs.nixlore.dev>
In-Reply-To: <41707@nixpkgs.nixlore.dev>
References: <41707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41707#issuecomment-395903558
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for submitting this pull request. CUPS 2.2.6 source is still available under the original URL (I just checked). The download error you apparently experienced seems to have been temporary.

I am going to close this because Version 2.3b5 is a beta version, which we try to avoid in nixpkgs for important packages like CUPS.

However, we could upgrade CUPS to released version 2.2.8. Please feel free to open a new PR if you would like to do that. If you do, please base the PR on the `staging` branch since it causes a large number of rebuilds.
