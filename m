From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate outputs
Date: Thu, 01 Jun 2017 21:07:34 +0000
Message-ID: <26153.c305620769@nixpkgs.nixlore.dev>
In-Reply-To: <26153@nixpkgs.nixlore.dev>
References: <26153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26153#issuecomment-305620769
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think that would be better with the way we handle default outputs now.  It would also mean that `filter` would be changed to simple `tail` :-)
