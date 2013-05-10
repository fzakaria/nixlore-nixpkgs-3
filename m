From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make openvpn work with networkmanagerapplet
Date: Fri, 10 May 2013 22:42:25 +0000
Message-ID: <518.c17748377@nixpkgs.nixlore.dev>
In-Reply-To: <518@nixpkgs.nixlore.dev>
References: <518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518#issuecomment-17748377
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what is in /etc, but why copy libs? why not wrap with LD_PRELOAD?
