From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 08 Mar 2016 09:15:14 +0000
Message-ID: <7701.c193682418@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-193682418
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged master. Most stuff should be good, except for kde-5 packages. I tried to help git with the merge by f306e67e15b, and I got few conflicts, but the result is not good. @ttuegel: I assume you (partially) remember the changes you've done so you might be better able to fix this.

Except for this kde-5 stuff, my system seems to be running fine on this, but "intrigued bystanders" are welcome to test :-) Note that Hydra probably won't produce binaries for a week at least, with the current amount of overload.
