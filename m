From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.68.1 -> 0.69.0
Date: Sat, 12 May 2018 06:47:30 +0000
Message-ID: <40375.c388534883@nixpkgs.nixlore.dev>
In-Reply-To: <40375@nixpkgs.nixlore.dev>
References: <40375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40375#issuecomment-388534883
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> colorlog is only used by the check_config script. Do you need this?

I don't, but I have used it - I think it makes sense to have it working to ease things for new users.
