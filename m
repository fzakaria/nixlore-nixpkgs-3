From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: include requirements of dependencies
Date: Sat, 26 May 2018 08:17:43 +0000
Message-ID: <41080.c392245788@nixpkgs.nixlore.dev>
In-Reply-To: <41080@nixpkgs.nixlore.dev>
References: <41080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41080#issuecomment-392245788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Do you have a idea how to get rid of something like `zwave.workaround`?
For example, we can not rely on each component having one of `setup`, `async_setup`, `setup_platform` or `async_setup_platform`.
