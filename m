From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: notmuch: revert 6258728, move sourceRoot setting to top-level
Date: Tue, 31 Mar 2015 08:25:29 +0000
Message-ID: <7102.c87993187@nixpkgs.nixlore.dev>
In-Reply-To: <7102@nixpkgs.nixlore.dev>
References: <7102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7102#issuecomment-87993187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the problem comes from an intuitiveness in packageOverrides, specifically the `pkgs` parameter being the version _before_ applying the changes, whereas many people would rather expect the fixed point in there. Would you post how exactly you use it with this?
