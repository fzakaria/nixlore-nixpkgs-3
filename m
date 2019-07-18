From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 21:09:51 +0000
Message-ID: <65017.c512988800@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512988800
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this change to my system nixos configuration: https://github.com/colemickens/nixcfg/commit/6a05bda36cd1aaa3c764fff95f58e293cd87833b. I rebuilt, and rebooted, and there is still no iris available for me: `tree /run/opengl-driver | grep iris` -> no results.
