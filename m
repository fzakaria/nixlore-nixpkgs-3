From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: splitString illogical behaviour
Date: Fri, 10 Mar 2017 00:38:45 +0000
Message-ID: <23681.c285534808@nixpkgs.nixlore.dev>
In-Reply-To: <23681@nixpkgs.nixlore.dev>
References: <23681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23681#issuecomment-285534808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me suggest:
- [x] consensus on what the exact behavior should be (post right below)
- [x] implementation of that, not significantly less efficient than the current one (which is inefficient enough)
- [x] instantiate Hydra jobs before+after and check for changed hashes
