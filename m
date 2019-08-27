From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix drm and vulkan support
Date: Tue, 27 Aug 2019 21:37:10 +0000
Message-ID: <64442.c525493233@nixpkgs.nixlore.dev>
In-Reply-To: <64442@nixpkgs.nixlore.dev>
References: <64442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64442#issuecomment-525493233
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I've just pushed the commit that adds `libplacebo` to master (https://github.com/NixOS/nixpkgs/commit/0a72c327232108a90153a9bd69f86271553039af) so that `dav1d` and other packages can use it in the meantime.

(The rest of this PR has most likely to be delayed until the release of mpv 0.30.0.)
