From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: Qt4 -> Qt5, disable emu-compatibility.com in About menu
Date: Sun, 01 Oct 2017 15:44:39 +0000
Message-ID: <29899.c333385424@nixpkgs.nixlore.dev>
In-Reply-To: <29899@nixpkgs.nixlore.dev>
References: <29899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29899#issuecomment-333385424
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your example presumes that SDL and OpenAL can't be built at the same time. That isn't true, most emulators that have multiple audio/video backends allow to choose which one to use in preferences, including Yabause.
