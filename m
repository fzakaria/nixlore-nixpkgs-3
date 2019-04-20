From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.oci8: 2.1.8 -> 2.2.0
Date: Sat, 20 Apr 2019 15:38:28 +0000
Message-ID: <59926.c485136697@nixpkgs.nixlore.dev>
In-Reply-To: <59926@nixpkgs.nixlore.dev>
References: <59926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59926#issuecomment-485136697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we may want to wait for #59904 to merge and rebase this on top to not cause conflicts.

My motivation for a separate PR was to make this easier to backport. #59904 changes quite a bit and makes a straight cherry pick not possible. I'm good either way though, so long as we backport the update to 19.03 :smile:
