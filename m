From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Sat, 04 Apr 2020 12:56:53 +0000
Message-ID: <83769.c609024691@nixpkgs.nixlore.dev>
In-Reply-To: <83769@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#issuecomment-609024691
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking an interest. What's your opinion on the way the `users.php` is created? If I understand correctly, this was previously read-only / part of the derivation? Was there some specific reason for this? Should we put a warning if `usersFile` is defined?
