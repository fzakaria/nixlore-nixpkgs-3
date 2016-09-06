From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make /var/empty immutable (with chattr +i)
Date: Tue, 06 Sep 2016 18:14:12 +0000
Message-ID: <18365.c245039812@nixpkgs.nixlore.dev>
In-Reply-To: <18365@nixpkgs.nixlore.dev>
References: <18365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18365#issuecomment-245039812
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda it did, but I pushed a fix for `rm: cannot remove '/var/empty': Operation not permitted`
