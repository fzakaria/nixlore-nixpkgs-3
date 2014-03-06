From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: widelands now old build 17: some 'was not declared in this scope' in main.cc
Date: Thu, 06 Mar 2014 07:50:49 +0000
Message-ID: <1883.c36832280@nixpkgs.nixlore.dev>
In-Reply-To: <1883@nixpkgs.nixlore.dev>
References: <1883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1883#issuecomment-36832280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It's no longer built by Hydra (hydraPlatforms = [];), you referred to builds more than a year old;
- it's since c88055e1a (EDIT: that was the last change to platforms, it isn't built longer);
- the error is the same for me;
- when upgrading, please, use some newer libpng, if possible.
