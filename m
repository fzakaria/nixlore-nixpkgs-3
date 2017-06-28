From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS Manual: Make it easier to debug
Date: Wed, 28 Jun 2017 23:55:16 +0000
Message-ID: <26940.c311824064@nixpkgs.nixlore.dev>
In-Reply-To: <26940@nixpkgs.nixlore.dev>
References: <26940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26940#issuecomment-311824064
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc You didn't use `printf %s "${version}`. If version contains e.g. %s%d, undefined behavior will happen.
