From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa package is broken on nixos 18.09 channel
Date: Sat, 19 Jan 2019 23:36:54 +0000
Message-ID: <48489.c455824272@nixpkgs.nixlore.dev>
In-Reply-To: <48489@nixpkgs.nixlore.dev>
References: <48489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48489#issuecomment-455824272
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I installed a fresh 18.09 system and wondered why I couldn't use exa, and found that the binary was installed in lib/ instead of bin/. 
After rebuilding my systems today, everything works as expected.
