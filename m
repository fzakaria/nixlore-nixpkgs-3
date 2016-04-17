From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Sun, 17 Apr 2016 17:27:57 +0000
Message-ID: <14778.c211066361@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-211066361
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why `/tmp` can't be a reulgar filesystem under `fileSystems` ? It's like we're reinventing all the options for it that are already available with `fileSystems`.
