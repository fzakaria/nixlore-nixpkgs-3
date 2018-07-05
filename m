From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autorandr: make default target in systemd service configurable
Date: Thu, 05 Jul 2018 13:06:26 +0000
Message-ID: <42398.c402715411@nixpkgs.nixlore.dev>
In-Reply-To: <42398@nixpkgs.nixlore.dev>
References: <42398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42398#issuecomment-402715411
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil yes I did, checked the resulting `.service` file and started the service which works fine.
I didn't write a test though as I'm absolutely not sure if there's a reliable way to simulate monitors (and monitor switches) during a testcase in a VM session
