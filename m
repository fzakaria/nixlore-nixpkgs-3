From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: add a symlink for libGLESv2.so.2
Date: Wed, 11 Apr 2018 04:12:55 +0000
Message-ID: <9024.c380321480@nixpkgs.nixlore.dev>
In-Reply-To: <9024@nixpkgs.nixlore.dev>
References: <9024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9024#issuecomment-380321480
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It seems like this file (builder-legacy340.sh) no longer exists in this directory, and the special command (from https://github.com/NixOS/nixpkgs/commit/ebe67d3c85d861e9cb61067e325b3ef7850cc2cf) to soft-link libGLESv2.so.1 to libGLESv2.so.2 is no longer there. Was this removed intentionally?
