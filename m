From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Global shortcuts triggering dbus commands are defunct in Plasma
Date: Sat, 20 Jul 2019 19:18:50 +0000
Message-ID: <38219.c513492522@nixpkgs.nixlore.dev>
In-Reply-To: <38219@nixpkgs.nixlore.dev>
References: <38219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38219#issuecomment-513492522
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try installing the nixos package with attribute name qt5.full.  Prior to installing that package I had the same issue.  Afterwards, it worked.
