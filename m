From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Darwin gtk2/pygtk quartz backend
Date: Sat, 24 Dec 2016 00:34:54 +0000
Message-ID: <21382.c269060264@nixpkgs.nixlore.dev>
In-Reply-To: <21382@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382#issuecomment-269060264
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more experiments, it appears to me as if ApplicationServices should go into the propagatedBuildInputs of cairo.
