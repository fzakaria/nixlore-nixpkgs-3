From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.4.2
Date: Fri, 07 Aug 2020 23:35:20 +0000
Message-ID: <87957.c670784568@nixpkgs.nixlore.dev>
In-Reply-To: <87957@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957#issuecomment-670784568
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have spun m4b-tool out as its own package and made `fdk-aac-encoder` an optional default dependency. I have also added a comment explaining how to build with ffmpeg with full FDK aac support, but it builds against `ffmpeg` by default.
