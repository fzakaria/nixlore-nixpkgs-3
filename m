From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox{-esr,-bin,}: update to 64.0, 60.4.0esr
Date: Thu, 13 Dec 2018 08:07:04 +0000
Message-ID: <51863.c446877451@nixpkgs.nixlore.dev>
In-Reply-To: <51863@nixpkgs.nixlore.dev>
References: <51863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51863#issuecomment-446877451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you agree we should sync expression in release-18.09 from master in terms of using the identifier `ffversion` vs. `version`?  I think the difference unnecessarily complicates cherry-picks.
