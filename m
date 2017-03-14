From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only one monitor is working when one is plugged into CPU (Intel) the other into GPU (AMD)
Date: Tue, 14 Mar 2017 19:12:06 +0000
Message-ID: <23744.c286529394@nixpkgs.nixlore.dev>
In-Reply-To: <23744@nixpkgs.nixlore.dev>
References: <23744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23744#issuecomment-286529394
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the radeon driver cause my PC's screen to flicker (trying to start the display-manager service for a limited number of times) then gives me a terminal login screen (no x server). I am using amdgpu, and ubuntu uses it as well, so probably it's not a problem with the driver (but maybe some kernelParams for that, although I don't know what should I try)
