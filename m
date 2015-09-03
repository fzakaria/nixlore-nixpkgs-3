From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Thu, 03 Sep 2015 13:33:36 +0000
Message-ID: <9607.c137446762@nixpkgs.nixlore.dev>
In-Reply-To: <9607@nixpkgs.nixlore.dev>
References: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607#issuecomment-137446762
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to say it's a list of string, I think it must be noted that it's just a string in the end in the builder. The fact is that all `*Flags` really are strings, but nix converts lists to string. So I don't think that description is really good.

In theory the correct thing is writing `*Flags` as strings, but because we like lists, we use lists and nix does the rest.
