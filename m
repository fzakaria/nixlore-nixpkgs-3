From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Thu, 25 Dec 2014 13:20:17 +0000
Message-ID: <5466.c68103131@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68103131
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe modprobe should be wrapped to use /run/... if no modules dir is specified?
