From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Thu, 01 Aug 2019 13:21:14 +0000
Message-ID: <64400.c517285236@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-517285236
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On what platform is there still an actual distinction between `SHARED` and `MODULE` [libraries](https://cmake.org/cmake/help/latest/command/add_library.html#normal-libraries)? I don't think there is one. It seems bizarre to provide multiple copies of the library just to get a different filename and `SONAME`. But improving this situation is a question of whether anyone wants to overhaul `luv`'s build script.
