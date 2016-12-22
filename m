From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Thu, 22 Dec 2016 22:12:31 +0000
Message-ID: <21327.c268902248@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-268902248
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to go via a suid wrapper
