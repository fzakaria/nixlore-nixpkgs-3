From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages fail to build due to tests using locks
Date: Sat, 07 Oct 2017 13:40:09 +0000
Message-ID: <28974.c334935805@nixpkgs.nixlore.dev>
In-Reply-To: <28974@nixpkgs.nixlore.dev>
References: <28974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28974#issuecomment-334935805
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if they're flaky, we can disable them for now, in all packages where they are.  Any better suggestions?  (It would be a stdenv rebuild.)
