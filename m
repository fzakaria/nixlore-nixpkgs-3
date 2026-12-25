From: "RealHypnoticOcelot" <RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnircm: init at 1.1.1
Date: Fri, 25 Dec 2026 03:34:39 +0000
Message-ID: <607113.rc5052259153@nixpkgs.nixlore.dev>
In-Reply-To: <607113.rc5052189304@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev> <607113.rc5052189304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113#discussion_r5052259153
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225033439.gLSFEaGHFyKt04VeCx_waT0Z92t2kMt_6rhkGYb0XWE@z>

> diff --git a/pkgs/by-name/om/omnircm/70-switch.rules b/pkgs/by-name/om/omnircm/70-switch.rules

As far as I can tell, `UdevInstaller.cs` is only used with a button in the UI, and doesn't work with a read-only file system.
