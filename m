From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Wed, 28 Feb 2018 07:29:57 +0000
Message-ID: <36108.c369146341@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-369146341
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Thanks for packaging AppDaemon! We should probably add an AppDaemon option to the home-assistant module, something like `appdaemon.enable`, `appdaemon.configDir`, `appdaemon.config` and possibly `appdaemon.apps` (for the last one I have no idea how it could work). Do you want me to do that? I have however no experience with using AppDaemon.
