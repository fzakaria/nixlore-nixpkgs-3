From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 11:27:15 +0000
Message-ID: <18803.c248583804@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248583804
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that easy and simple are not the same thing - this chnage makes things more simple

the cost is removing a simple call the benefit is having a consistent comprehensible option pattern
