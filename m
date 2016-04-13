From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Fix 2.0.3
Date: Wed, 13 Apr 2016 10:09:34 +0000
Message-ID: <14630.c209351836@nixpkgs.nixlore.dev>
In-Reply-To: <14630@nixpkgs.nixlore.dev>
References: <14630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14630#issuecomment-209351836
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to closure-size. Changing `cups` to `cups.out` in the rpath for example fixes that lib
