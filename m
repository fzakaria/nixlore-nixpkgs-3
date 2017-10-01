From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: Qt4 -> Qt5, disable emu-compatibility.com in About menu
Date: Sun, 01 Oct 2017 05:17:22 +0000
Message-ID: <29899.c333354324@nixpkgs.nixlore.dev>
In-Reply-To: <29899@nixpkgs.nixlore.dev>
References: <29899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29899#issuecomment-333354324
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's semantically redundant, verbose (asserts, `optional`, ...), and requires one flag for every optional dependency, which doesn't scale very well.
