From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Organize KDE packages correctly
Date: Wed, 04 Oct 2017 09:15:49 +0000
Message-ID: <23239.c334097124@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239#issuecomment-334097124
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a package provides a program (not a library) and needs qt5 (not KDE libraries), is the choice to use `libsForQt5.callPackage` rather than `callPackage` just stylistic, or is it consequential?
