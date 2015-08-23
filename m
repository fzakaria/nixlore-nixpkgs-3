From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Sun, 23 Aug 2015 12:50:54 +0000
Message-ID: <9343.c133830151@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-133830151
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akaWolf I'm going to adjust the Qt `setupHook` to set those variables at build-time. Then all you will need to do is wrap the program with the environment variables provided. In the mean time, could you change the `buildInputs` for Qt Creator so that it only depends on the submodules it needs from `qt54`?
