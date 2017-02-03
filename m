From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsoncpp: update and drop old version
Date: Fri, 03 Feb 2017 16:20:34 +0000
Message-ID: <22404.c277291558@nixpkgs.nixlore.dev>
In-Reply-To: <22404@nixpkgs.nixlore.dev>
References: <22404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22404#issuecomment-277291558
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually platforms was set to all before the 1.7 update. I picked a darwin specific hack from that version thinking it would be enough, but apparently it's not. I'll add that preBuild line before merging then.
