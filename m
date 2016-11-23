From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Wed, 23 Nov 2016 17:47:59 +0000
Message-ID: <15931.c262585198@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-262585198
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm sorry for that overlong delay.)

@pschuprikov: your approach seems better to me, even if more complicated; are you (still) interested in finishing **and testing** it? (I assume you have some boost-dependent project.) I suppose at least self-inclusion still needs to be fixed up, e.g. in a way similar to my commit.
