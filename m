From: "madhukar93" <madhukar93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brightness control broken in kde plasma on master
Date: Thu, 24 Oct 2019 08:44:43 +0000
Message-ID: <71102.c545813585@nixpkgs.nixlore.dev>
In-Reply-To: <71102@nixpkgs.nixlore.dev>
References: <71102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71102#issuecomment-545813585
X-GitHub-Login: madhukar93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mentioning again: explicitly adding `powerdevil` to `environment.systemPackages` fixes the issue

this stops showing up -
```powerdevil: "DBus Backend error: service start org.kde.powerdevil.backlighthelper failed: Bus name not found in system service directory"```
