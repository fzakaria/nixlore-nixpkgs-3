From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tengine: 2.2.3 -> 2.3.0
Date: Sat, 25 May 2019 08:50:32 +0000
Message-ID: <61907.c495889192@nixpkgs.nixlore.dev>
In-Reply-To: <61907@nixpkgs.nixlore.dev>
References: <61907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61907#issuecomment-495889192
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The buildsystem checks if /etc/resolve.conf exists.
It could be patched to skip this check to make the build work:

https://github.com/alibaba/tengine/blob/master/auto/unix#L1075
