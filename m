From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] trunk-combined fails to evaluate
Date: Thu, 10 Jan 2019 15:20:19 +0000
Message-ID: <53751.c453132716@nixpkgs.nixlore.dev>
In-Reply-To: <53751@nixpkgs.nixlore.dev>
References: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751#issuecomment-453132716
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's so, one work-around would be to keep aarch64 in a separate jobset+channel, but that would have some down-sides as well.
