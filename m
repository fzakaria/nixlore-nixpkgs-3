From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Wed, 26 Jul 2017 18:35:20 +0000
Message-ID: <27513.c318143527@nixpkgs.nixlore.dev>
In-Reply-To: <27513@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#issuecomment-318143527
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything works once logged in. I couldn't find out how to create a systemd unit to launch prlcc in the getty "environment" (to allow dynamic resolution on the login window) though...
