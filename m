From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.libqtxdg: 3.3.1 -> 3.4.0
Date: Sat, 02 Nov 2019 18:05:45 +0000
Message-ID: <72182.c549067387@nixpkgs.nixlore.dev>
In-Reply-To: <72182@nixpkgs.nixlore.dev>
References: <72182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72182#issuecomment-549067387
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resticting the platform to linux, as it fails to build on darwin.

Doing the same for other components of LXQt that depends on `libqtxdg`.
