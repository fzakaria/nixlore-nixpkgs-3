From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add Tarsnap backup service module
Date: Sun, 02 Mar 2014 12:20:51 +0000
Message-ID: <1823.c36452756@nixpkgs.nixlore.dev>
In-Reply-To: <1823@nixpkgs.nixlore.dev>
References: <1823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1823#issuecomment-36452756
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR: tarsnap backups now happen at 1:15am by default and you can customize the tarsnap archive label.

In the future, it might be more sensible to have the ability to manage multiple archives through `cron`/`systemd`, so you can keep separate archives for separate sets of directories. Right now though, I just use one for the whole system which is fine.

This PR should be ready to go if someone could review.
