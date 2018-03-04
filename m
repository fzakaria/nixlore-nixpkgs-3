From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Sun, 04 Mar 2018 19:54:01 +0000
Message-ID: <36306.c370258327@nixpkgs.nixlore.dev>
In-Reply-To: <36306@nixpkgs.nixlore.dev>
References: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306#issuecomment-370258327
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to say that reverting d09e425 on top of current release-17.09 (9885b4c) fixed the issue for me.
