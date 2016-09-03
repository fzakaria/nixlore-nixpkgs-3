From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark spl as broken spl on kernel 4.7 or higher
Date: Sat, 03 Sep 2016 11:48:54 +0000
Message-ID: <18251.c244542102@nixpkgs.nixlore.dev>
In-Reply-To: <18251@nixpkgs.nixlore.dev>
References: <18251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18251#issuecomment-244542102
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `versionAtLeast` seems to be the one (though note arg order)
