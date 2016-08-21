From: "oleks" <oleks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular cannot open PDF files outside of KDE
Date: Sun, 21 Aug 2016 08:38:25 +0000
Message-ID: <14390.c241245681@nixpkgs.nixlore.dev>
In-Reply-To: <14390@nixpkgs.nixlore.dev>
References: <14390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14390#issuecomment-241245681
X-GitHub-Login: oleks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the mentioned workaround didn't work for me. Listing `pkgs.shared_mime_info` in my `environment.systemPackages` creates no `/share/` directory.
