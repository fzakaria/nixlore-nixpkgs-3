From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.11 -> 1.13
Date: Fri, 23 Feb 2018 21:40:14 +0000
Message-ID: <35324.c368146274@nixpkgs.nixlore.dev>
In-Reply-To: <35324@nixpkgs.nixlore.dev>
References: <35324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35324#issuecomment-368146274
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg eval

I think the problem here is changing the base doesn't trigger a re-eval, and I think this eval ^ will fix all the wrong labels. Do you have additional cases of the labels being definitely wrong, other than the labels not being fixed when the base is changed?
