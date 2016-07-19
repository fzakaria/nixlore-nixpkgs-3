From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage-packages: keep versioned aliases for default packages
Date: Tue, 19 Jul 2016 20:59:10 +0000
Message-ID: <14643.c233763743@nixpkgs.nixlore.dev>
In-Reply-To: <14643@nixpkgs.nixlore.dev>
References: <14643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14643#issuecomment-233763743
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to go into the exact opposite direction. I'm working towards removing  all "non-default" packages from our package set, i.e. attributes with a version suffix will cease to exist entirely.
