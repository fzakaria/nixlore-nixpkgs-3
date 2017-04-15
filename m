From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: add module
Date: Sat, 15 Apr 2017 13:07:08 +0000
Message-ID: <24928.c294292169@nixpkgs.nixlore.dev>
In-Reply-To: <24928@nixpkgs.nixlore.dev>
References: <24928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24928#issuecomment-294292169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out the source and autotune defaults are more or less static:

https://github.com/fenrus75/powertop/blob/master/src/tuning/tuning.cpp#L323
