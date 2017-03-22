From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 22 Mar 2017 08:25:00 +0000
Message-ID: <21321.c288329148@nixpkgs.nixlore.dev>
In-Reply-To: <21321@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#issuecomment-288329148
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried setting doCheck = true; and it shows 0 tests as being run. There's a tests directory and a tox.ini file, so I assume that means it uses tox?
