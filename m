From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport hedgewars 1.0.0 to 19.09?
Date: Sat, 04 Apr 2020 20:30:16 +0000
Message-ID: <73829.c609085008@nixpkgs.nixlore.dev>
In-Reply-To: <73829@nixpkgs.nixlore.dev>
References: <73829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73829#issuecomment-609085008
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as an explanation: Packaging the beta was my fault. Before, hedgewars was completely broken because its haskell dependencies didn't build anymore, so my take was that a compiling beta is still better than a broken stable release.
Also, both their blog post and their forums said that the beta was already quite usable.

It's just that I didn't stay put on it to also package the 1.0.0 after release, so sorry about that.
