From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 07:53:59 +0000
Message-ID: <36108.c369506494@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-369506494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Please see my comment regarding the AppDaemon expression.

@GrahamcOfBorg build pythonPackages.websocket-client python3Packages.websocket-client pythonPackages.aiohttp-jinja2 python3Packages.aiohttp-jinja2 pythonPackages.deluge-client python3Packages.deluge-client pythonPackages.sseclient python3Packages.sseclient pythonPackages.async python3Packages.async pythonPackages.yahooweather python3Packages.yahooweather pythonPackages.ha-ffmpeg python3Packages.ha-ffmpeg
