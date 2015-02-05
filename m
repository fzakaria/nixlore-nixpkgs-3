From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add non-root temporary FHS chrootenv
Date: Thu, 05 Feb 2015 16:00:06 +0000
Message-ID: <6177.c73070869@nixpkgs.nixlore.dev>
In-Reply-To: <6177@nixpkgs.nixlore.dev>
References: <6177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6177#issuecomment-73070869
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wanted to do this actually, but feared Backwards Compatibility beast. We can just do `steam = steamChrootEnv` though.
