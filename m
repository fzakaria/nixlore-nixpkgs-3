From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix install script errors on high sierra 10.13.4 (17E199)
Date: Thu, 19 Apr 2018 16:03:15 +0000
Message-ID: <39115.c382790775@nixpkgs.nixlore.dev>
In-Reply-To: <39115@nixpkgs.nixlore.dev>
References: <39115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39115#issuecomment-382790775
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that uninstalling JAMF and clearing system level nix installation artifacts let us run the installer successfully. Perhaps we should just exit the installer if JAMF is detected.
