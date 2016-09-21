From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 08:29:54 +0000
Message-ID: <18792.c248545776@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#issuecomment-248545776
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's not the right approach. When changing the default gem dir, the ruby-installed gems like json don't appear anymore.
