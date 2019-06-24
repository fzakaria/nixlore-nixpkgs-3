From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx11: init at 11.0.3+1
Date: Mon, 24 Jun 2019 15:23:55 +0000
Message-ID: <63574.c505058599@nixpkgs.nixlore.dev>
In-Reply-To: <63574@nixpkgs.nixlore.dev>
References: <63574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63574#issuecomment-505058599
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I've fixed Darwin problems. No idea what happens with your build though. I've tested in against master now, it builds for me on x86_64 NixOS.

Most curious is that it's in OpenJDK, not in OpenJFX. Why would it try to download anything?
