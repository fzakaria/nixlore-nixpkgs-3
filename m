From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_6: fix sanitizers under libstdc++
Date: Tue, 29 May 2018 16:26:41 +0000
Message-ID: <41065.c392840884@nixpkgs.nixlore.dev>
In-Reply-To: <41065@nixpkgs.nixlore.dev>
References: <41065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41065#issuecomment-392840884
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this blocked? As of #41081 I'm pretty sure the sanitizers have been outright broken for clang/libstdc++ (the more common configuration) on master, which is a step backwards from the initial state of affairs.
