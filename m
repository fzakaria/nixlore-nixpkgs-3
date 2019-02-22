From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Fri, 22 Feb 2019 04:51:07 +0000
Message-ID: <55958.c466273039@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466273039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I define a mqtt sensor in my nixos config, will the nixos module be able to do the conversion from sensor.mqtt to mqtt.sensor (I don't fully understand the code in the nixos module, especially the useComponentPlatform code) ?

Not yet. I will implement that once I was able to solve the stack overflow issue.
