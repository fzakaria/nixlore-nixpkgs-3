From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: init at 1.0.0
Date: Sun, 09 Jul 2017 13:54:00 +0000
Message-ID: <27181.c313921243@nixpkgs.nixlore.dev>
In-Reply-To: <27181@nixpkgs.nixlore.dev>
References: <27181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27181#issuecomment-313921243
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to revise this due to commit f3ce85235 which removed `makeQtWrapper` (apparently it is no longer needed) (I cannot find _why_ it is no longer needed though, maybe you can enlighten me @ttuegel).
