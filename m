From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Fri, 21 Oct 2016 15:16:36 +0000
Message-ID: <19668.c255405102@nixpkgs.nixlore.dev>
In-Reply-To: <19668@nixpkgs.nixlore.dev>
References: <19668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668#issuecomment-255405102
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @groxxda There’s still the issue I commented. Better to deprecate the string-only version so we can get rid of the hack at next release.
