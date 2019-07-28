From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: wrapQtAppsHook, add xrandr for lwjgl 2.9.2
Date: Sun, 28 Jul 2019 18:20:46 +0000
Message-ID: <65486.c515783876@nixpkgs.nixlore.dev>
In-Reply-To: <65486@nixpkgs.nixlore.dev>
References: <65486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65486#issuecomment-515783876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and works fine, tested launching a vanilla 1.14 instance.
For some reason the bin folder contains some shared object files and jar files that are only used internally. Those should be moved to the appropriate directories if possible, but I can address that in a seperate PR.
