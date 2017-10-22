From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: support alternate smtp ports when relaying
Date: Sun, 22 Oct 2017 13:07:24 +0000
Message-ID: <30685.c338475962@nixpkgs.nixlore.dev>
In-Reply-To: <30685@nixpkgs.nixlore.dev>
References: <30685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30685#issuecomment-338475962
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I altered this such that `25` is the default value of `relayPort`, and it is always included explicitly unless the `relayHost` is empty string (since `relayhost = :25` is not valid)
