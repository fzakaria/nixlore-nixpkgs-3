From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add collectd module
Date: Sat, 13 Sep 2014 11:43:25 +0000
Message-ID: <4056.c55491549@nixpkgs.nixlore.dev>
In-Reply-To: <4056@nixpkgs.nixlore.dev>
References: <4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4056#issuecomment-55491549
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a collectd configuration at home, which is unfortunately not accessible to me until monday. I'd like to see how well it maps to this module. (There, I have defined a list of plugins (listOf str) to load. Many plugins don't need a particular config to work, so I find this convenient.)
