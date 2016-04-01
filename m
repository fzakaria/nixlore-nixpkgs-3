From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.mozc: build protobuf dependency using clang.
Date: Fri, 01 Apr 2016 17:12:47 +0000
Message-ID: <14373.c204475053@nixpkgs.nixlore.dev>
In-Reply-To: <14373@nixpkgs.nixlore.dev>
References: <14373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14373#issuecomment-204475053
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, what happens if I attempt to link against protobuf with g++, the same thing, only in reverse?
EDIT: never mind, for some reason I got the impression this changed the toplevel protobuf.

There's a recent proposal to do something similar for qt4 to fix skype, so I don't think it's out of the question to do this, if it's really what it takes to get it to work, but I agree that it feels wrong.
