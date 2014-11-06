From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Fix build on systems with store optimisation
Date: Thu, 06 Nov 2014 17:25:33 +0000
Message-ID: <4273.c62016882@nixpkgs.nixlore.dev>
In-Reply-To: <4273@nixpkgs.nixlore.dev>
References: <4273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4273#issuecomment-62016882
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I pushed a revert of my patch to staging: 576092eec4d29c0ca6bc9f53d46856f22d095794

I tested minimally (ruby builds and I can print("Hello\n");).
