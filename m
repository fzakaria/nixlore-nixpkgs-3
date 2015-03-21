From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 19:02:21 +0000
Message-ID: <6883.c84423526@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84423526
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as the style problem goes, I'm seeing it when running kdeApps Akregator and Okular in Plasma5. So in systemPackages, I have `kde5.kdepim kde5.okular`. Okular looks nice with the Breeze theme, but Akregator (which gets linked to the kdeApps kdelibs) is ugly with some default theme. You might want to make sure you're actually running the kdeApps versions of both these, not kde4.
