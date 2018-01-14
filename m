From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sun, 14 Jan 2018 22:03:58 +0000
Message-ID: <33675.c357546359@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357546359
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to use a tool to automatically generate nix expressions from home-assistants `requirements_all.txt`? Somthing like https://github.com/johbo/pip2nix.

I guess home-assistant wouldn't be very useful if most of the components are missing dependencies.
