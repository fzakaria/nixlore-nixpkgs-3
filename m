From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evilwm: init at 1.1.1 (#17104)
Date: Fri, 22 Jul 2016 20:29:10 +0000
Message-ID: <17178.c234648059@nixpkgs.nixlore.dev>
In-Reply-To: <17178@nixpkgs.nixlore.dev>
References: <17178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17178#issuecomment-234648059
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, they should be installed by default if `programs.man.enable` is toggled; alternatively, you can set `environment.extraOutputsToInstall = [ "man" ]` yourself.
