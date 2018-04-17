From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel panic on AWS nano
Date: Tue, 17 Apr 2018 22:53:15 +0000
Message-ID: <39078.c382182193@nixpkgs.nixlore.dev>
In-Reply-To: <39078@nixpkgs.nixlore.dev>
References: <39078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39078#issuecomment-382182193
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bug in netfilter? (which is the base of iptables)
