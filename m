From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Thu, 20 Sep 2018 08:50:12 +0000
Message-ID: <46724.c423098656@nixpkgs.nixlore.dev>
In-Reply-To: <46724@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#issuecomment-423098656
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sort of global state should be avoided when possible because you won't be able to install two versions of emby at the same time with it and I'm not sure if its cleaned up after uninstall.
