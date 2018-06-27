From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 06:13:34 +0000
Message-ID: <42631.c400554699@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400554699
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firefox on aarch64 error should be fixed now. I'll wait for graham to report the same issue I produced locally on two machines. Maybe the solution will become obvious to me on the meantime...

Another change that we can attempt is to enable WebRTC on aarch64 again. So far it is still disabled.
