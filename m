From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipelight lacks mozilla plugin
Date: Sat, 21 Jan 2017 12:25:14 +0000
Message-ID: <21004.c274258618@nixpkgs.nixlore.dev>
In-Reply-To: <21004@nixpkgs.nixlore.dev>
References: <21004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21004#issuecomment-274258618
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipelight is now officially discontinued: http://pipelight.net/

I found some issues with the nixpkgs package[1], but fixing those didn't fix HBO Nordic :-)

[1] A bad substituteInPlace messing up a "cabextract" function name, wrong --wine-path=... pointing to a directory instead of wine binary, reference to /usr/bin/id. Found via "pipelight-plugin --system-check".
