From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Use .dylib not .so on Darwin
Date: Wed, 13 Sep 2017 17:05:04 +0000
Message-ID: <29317.c329233273@nixpkgs.nixlore.dev>
In-Reply-To: <29317@nixpkgs.nixlore.dev>
References: <29317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29317#issuecomment-329233273
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's important, but there are a bunch of libraries that don't follow the convention for darwin and hardcode `so`. Perhaps this should look for both?
