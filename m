From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Linux latest is for the previous release
Date: Mon, 20 Apr 2020 14:10:50 +0000
Message-ID: <85504.c616579571@nixpkgs.nixlore.dev>
In-Reply-To: <85504@nixpkgs.nixlore.dev>
References: <85504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85504#issuecomment-616579571
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolutely correct in everything you've said.
I usually wait a bit to update latest until some of the kernel modules have come out with updates. Since I don't keep track of all of them, I generally wait until `x.y.2`. The specific reason 20.03 is behind is that I have not had the time to make the changes in the release branch.
The reason 19.09 is behind is that I was under the impression the "wandering latest release" thing was new to 20.03; I guess I was incorrect there.

If anybody would like to pick the right commits, please go ahead.
