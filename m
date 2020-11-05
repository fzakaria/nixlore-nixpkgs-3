From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: 2020.04.05 -> 2020.06.12
Date: Thu, 05 Nov 2020 09:44:53 +0000
Message-ID: <86592.c722265035@nixpkgs.nixlore.dev>
In-Reply-To: <86592@nixpkgs.nixlore.dev>
References: <86592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86592#issuecomment-722265035
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close this. We've updated to graalvm-ce and it doesn't work right now with the latest 2010.10.10 version. I'm upstreaming a change in how the standalone.jar is built that we consume.

I will update after the next release.
