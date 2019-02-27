From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.86.4 -> 0.87.1
Date: Wed, 27 Feb 2019 20:29:42 +0000
Message-ID: <55383.c468018115@nixpkgs.nixlore.dev>
In-Reply-To: <55383@nixpkgs.nixlore.dev>
References: <55383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55383#issuecomment-468018115
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It will be difficult for me to test this because my setup is a little bit complicated, but you'd just have to define `platform=mqtt` for a sensor to test it.

I tested it with the configuration you provided in #55958 and can confirm that `mqtt.sensor` is picked up.
