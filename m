From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: "unable to decommit memory: Invalid argument"
Date: Thu, 01 Sep 2016 10:58:26 +0000
Message-ID: <18118.c244045574@nixpkgs.nixlore.dev>
In-Reply-To: <18118@nixpkgs.nixlore.dev>
References: <18118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18118#issuecomment-244045574
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd rather configure the build with `--disable-large-address-space` than patch the script. IMHO that's a cleaner solution.

Does anyone understand the implications of this setting, i.e. does it reduce performance in any significant way etc.?
