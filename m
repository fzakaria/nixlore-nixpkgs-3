From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: upgrade to 0.104.1, add support for zwave/zha adapters, add various python modules for components
Date: Sun, 19 Jan 2020 07:41:08 +0000
Message-ID: <77883.c575976297@nixpkgs.nixlore.dev>
In-Reply-To: <77883@nixpkgs.nixlore.dev>
References: <77883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77883#issuecomment-575976297
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

didn't realise it was your first time dealing with python. A lot of times, packages wont package tests even when making source distributions on PyPi, so we have to check out from github or gitlab so we can build from source + test to ensure the some assumptions weren't broken outside of normal package usage.
