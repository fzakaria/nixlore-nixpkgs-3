From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: Fix default extraOptions
Date: Fri, 20 Dec 2019 13:08:40 +0000
Message-ID: <76054.c567918738@nixpkgs.nixlore.dev>
In-Reply-To: <76054@nixpkgs.nixlore.dev>
References: <76054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76054#issuecomment-567918738
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in cases like this (and especially for service that won't be that widely used probably) the consistency is the most important thing. So if this is standard for services in nixpkgs then I believe it's right thing to do. I was more just making excuse why I instinctively removed the escaping rather than changed the defaults. Thanks for the feedback :100:
