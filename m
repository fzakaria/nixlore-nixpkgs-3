From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some trivial enhancements to startkde
Date: Thu, 19 Mar 2015 21:46:51 +0000
Message-ID: <6891.c83771998@nixpkgs.nixlore.dev>
In-Reply-To: <6891@nixpkgs.nixlore.dev>
References: <6891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6891#issuecomment-83771998
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to make the shell changes because this is just a modified version of the script provided by upstream. Yes, "quotes should always be there," but if upstream wants weird stuff to happen, I want weird stuff to happen.

Right, I initially read the comment and thought that the script was completely different from the upstream one. When I later started digging the upstream code I realised that this was almost the same but it was too late already =).

I’ll send my changes upstream then. Feel free to cherry-pick the other two commits for now.
