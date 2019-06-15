From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable grub debug output by default
Date: Sat, 15 Jun 2019 16:29:16 +0000
Message-ID: <62905.c502380459@nixpkgs.nixlore.dev>
In-Reply-To: <62905@nixpkgs.nixlore.dev>
References: <62905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62905#issuecomment-502380459
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rollbacks don't necessarily fix filesystem configuration issues. E.g. when you're migrating to ZFS.
Edit: Ideally this probably wouldn't be a problem because you wouldn't transition your system in an unsafe manner, however it's precisely the non-ideal situations where things like this would help more, I think.
