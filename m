From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 15:43:11 +0000
Message-ID: <5371.c67340659@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67340659
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit is `/run/opengl-driver/lib/libsystemd-daemon.so.0`. That file should not exist in `/run/opengl-driver/lib`.
