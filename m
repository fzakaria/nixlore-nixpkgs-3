From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Tue, 10 Jun 2014 11:06:05 +0000
Message-ID: <2692.c45600126@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-45600126
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted this in release-14.04, because IMHO this kind of global behaviour change is not a good idea there. At least not until it has had a lot of soak time in master.
