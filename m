From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer package is broken
Date: Thu, 14 Jan 2016 11:14:23 +0000
Message-ID: <12362.c171615557@nixpkgs.nixlore.dev>
In-Reply-To: <12362@nixpkgs.nixlore.dev>
References: <12362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12362#issuecomment-171615557
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2chilled Picking a service can be done via combination of `imports` and `nixpkgs.config.packagesOverride` (to take newer `teamviewer` versions). Anyway, I've pushed the update to `release-15.09` branch.
