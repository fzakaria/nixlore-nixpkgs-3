From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.86.4 -> 0.87.1
Date: Wed, 27 Feb 2019 20:20:17 +0000
Message-ID: <55383.c468015081@nixpkgs.nixlore.dev>
In-Reply-To: <55383@nixpkgs.nixlore.dev>
References: <55383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55383#issuecomment-468015081
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be difficult for me to test this because my setup is a little bit complicated, but you'd just have to define `platform=mqtt` for a sensor to test it. 

By the way I had an import error for `aiounifi` using unify device_tracker platform, along with `pyunifi`- so I can sort of confirm both are needed!
