From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 27 Feb 2020 20:53:36 +0000
Message-ID: <80402.c592171584@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-592171584
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

being largely ignorant of the current font/emoji situation in nixpkgs, I'm fine with a properly rendered (even if different) emoji fonts. 

> But I don't see a better way to fix it :frowning:

Unfortunately, it look likes appimages requires a buildFHSUserEnv :(

Maybe the runscript can see if `$XDG_DATA_HOME/fonts` exists and try to reference that instead.
