From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mailnag package
Date: Fri, 12 Jun 2015 15:00:40 +0000
Message-ID: <8279.c111519212@nixpkgs.nixlore.dev>
In-Reply-To: <8279@nixpkgs.nixlore.dev>
References: <8279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8279#issuecomment-111519212
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `setupPyBuildFlags = [ "--build-base=$PWD" ];` fixes the problem. I'm currently try to understand where the race condition is
