From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execlineb: change execlineb wrapper to C script
Date: Sat, 19 Oct 2019 12:58:47 +0000
Message-ID: <71357.c544141108@nixpkgs.nixlore.dev>
In-Reply-To: <71357@nixpkgs.nixlore.dev>
References: <71357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71357#issuecomment-544141108
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I still think this should be the only execline attribute we offer. There’s no need for `execline-with-builtins`, IMO.
>
> You mean there is no need to export the unwrapped one?

Correct.
