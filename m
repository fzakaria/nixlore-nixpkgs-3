From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add hardware.enableAllUdevRules
Date: Sun, 06 Oct 2019 15:26:56 +0000
Message-ID: <69168.c538757715@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168#issuecomment-538757715
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the option as "add all environment.systemPackages to services.udev.packages" :-)

Yeah that's definitely a bit confusing. Some other name might be better. "enableExtraUdevRules" or something similar.
