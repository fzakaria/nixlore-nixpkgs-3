From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Tue, 10 Jun 2014 12:06:09 +0000
Message-ID: <2692.c45604903@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-45604903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just the thing that I did see people complaining about the channel checkout error right after installation (I ran into that one as well), which is unfixed in our default ISOs now. It could be worked-around by merging #2688 into release instead.
