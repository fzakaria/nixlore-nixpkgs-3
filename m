From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages: remove kernelHeaders
Date: Mon, 18 Apr 2016 21:20:00 +0000
Message-ID: <14784.c211584771@nixpkgs.nixlore.dev>
In-Reply-To: <14784@nixpkgs.nixlore.dev>
References: <14784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14784#issuecomment-211584771
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now updated klibc to use linuxHeaders and moved it out of linuxPackages. The reasoning for each step has been consolidated in the commit messages.
