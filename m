From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5 setup hook sets -fPIC which can break builds
Date: Sat, 20 Aug 2016 19:04:28 +0000
Message-ID: <17862.c241217781@nixpkgs.nixlore.dev>
In-Reply-To: <17862@nixpkgs.nixlore.dev>
References: <17862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17862#issuecomment-241217781
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the best thing to do is disable `-reduce-relocations`.
