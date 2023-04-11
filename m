From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 11 Apr 2023 11:30:31 +0000
Message-ID: <20649.c1503160033@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-1503160033
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That works now.
There seems to be another problem, `PyPlot` is using Python from Conda instead of using the one packaged in Nix
https://user-images.githubusercontent.com/23645788/231148669-1244a3f8-f253-4a01-bf48-7866f61814d6.png
