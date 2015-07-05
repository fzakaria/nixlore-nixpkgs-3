From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Sun, 05 Jul 2015 19:10:15 +0000
Message-ID: <8606.c118652956@nixpkgs.nixlore.dev>
In-Reply-To: <8606@nixpkgs.nixlore.dev>
References: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606#issuecomment-118652956
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have custom software that manages resolv.conf _without_ using resolvconv, and I don't see the benefit of modifying it to do that via resolvconf (other than working on distros where disabling resolvconf is a pain), and it would just complicate the system / make it more fragile. Considering how simple the patch is, and that the functionality is already needed by systemd-resolvd, I don't see the issue. If you don't wish to merge this please close the pull request.
