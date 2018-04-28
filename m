From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Sat, 28 Apr 2018 17:43:43 +0000
Message-ID: <36711.c385193541@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#issuecomment-385193541
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the default version of mono to 5.8 in master because 4.0 simply does not evaluate anymore. My thinking was that if packages require 4.8 or older, they should just specify that. But I don't know that much about the difference between mono 4 and mono 5.
