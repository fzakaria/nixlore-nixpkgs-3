From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic5: init at 2.0.1
Date: Mon, 13 Feb 2017 22:48:49 +0000
Message-ID: <22730.c279549087@nixpkgs.nixlore.dev>
In-Reply-To: <22730@nixpkgs.nixlore.dev>
References: <22730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22730#issuecomment-279549087
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the binary segfaults on darwin. I did find these configure flags when looking at the homebrew definition, perhaps you should include them. https://gist.github.com/LnL7/705c5800e52be9a0fac397b90a34893a#file-epic5-patch-L36
