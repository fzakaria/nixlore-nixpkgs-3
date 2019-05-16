From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add hook
Date: Thu, 16 May 2019 22:02:00 +0000
Message-ID: <61553.c493247168@nixpkgs.nixlore.dev>
In-Reply-To: <61553@nixpkgs.nixlore.dev>
References: <61553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61553#issuecomment-493247168
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it's a little bit out of place, but all the functionality I needed is already here. CMAKE_EXPORT_COMPILE_COMMANDS might work fine, but I have not found anything that works properly for make, etc. projects on all platforms.
