From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuid-wrapper activationScript is not atomic
Date: Thu, 01 Sep 2016 10:05:02 +0000
Message-ID: <18124.c244034550@nixpkgs.nixlore.dev>
In-Reply-To: <18124@nixpkgs.nixlore.dev>
References: <18124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18124#issuecomment-244034550
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to just not have /var/setuid-wrappers be a tmpfs since we're symlinking to a tmpfs anyway.
