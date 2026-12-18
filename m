From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: check internet only with cache.nixos.org
Date: Fri, 18 Dec 2026 16:04:07 +0000
Message-ID: <604217.c7845900656@nixpkgs.nixlore.dev>
In-Reply-To: <604217@nixpkgs.nixlore.dev>
References: <604217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604217#issuecomment-7845900656
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. I removed the `internet` check from the `required` list and left `internetCheckUrl` urls untouched.

Here's how the warning looks now in a "calamares gnome" ISO installer:
https://github.com/user-attachments/assets/66901996-1542-447b-8616-b7a89dda458c
