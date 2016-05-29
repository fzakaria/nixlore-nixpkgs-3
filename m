From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: fix for when libc doesn't have lib64 folder
Date: Sun, 29 May 2016 20:24:55 +0000
Message-ID: <15757.c222380788@nixpkgs.nixlore.dev>
In-Reply-To: <15757@nixpkgs.nixlore.dev>
References: <15757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15757#issuecomment-222380788
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a more thorough fix in https://github.com/NixOS/nixpkgs/commit/1b2139b3e2cda13c6816bafd22871ac60ddf83ac -- we can now cleanup things somewhat. Thanks for the original fix though and sorry for not getting the problem initially!
