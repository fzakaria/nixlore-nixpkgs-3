From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Sun, 12 May 2013 11:44:57 +0000
Message-ID: <441.c17776684@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17776684
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: grep udisk -ir pkgs/desktops/kde\* is empty, and that probably means that kde picks up whatever is available on the system. kdelibs is the package which contains the udisks code(99% chance or so). So when nixos kde module makes core kde apackages available, it can check for this passthru and pick the most appriate udisks verion.
