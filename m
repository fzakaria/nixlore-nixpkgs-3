From: "nicklowe" <nicklowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Sat, 07 Nov 2015 13:14:16 +0000
Message-ID: <8332.c154703498@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-154703498
X-GitHub-Login: nicklowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a rather poor, short sighted decision to disable TLS 1.2 by default. All you are potentially doing is creating a different compatibility problem for the future when RADIUS servers start defaulting to disabling TLS 1.0 and TLS 1.1

As Android 6.0 released with TLS 1.2 enabled by default, the compatibility issue is very quickly being mopped up server side.
