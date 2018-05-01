From: "Yoginski" <Yoginski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Tue, 01 May 2018 20:11:06 +0000
Message-ID: <24711.c385775674@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-385775674
X-GitHub-Login: Yoginski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Device: Dell XPS 9560

Solution for system freeze with discrete gpu enabled:
 `boot.kernelParams = [ "acpi_rev_override" ];`

It seems to be a problem with bbswitch.
