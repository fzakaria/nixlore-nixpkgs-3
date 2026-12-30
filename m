From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: 2.57.0 -> 2.63.7
Date: Wed, 30 Dec 2026 14:00:27 +0000
Message-ID: <584613.c8223249348@nixpkgs.nixlore.dev>
In-Reply-To: <584613@nixpkgs.nixlore.dev>
References: <584613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584613#issuecomment-8223249348
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IDK what's wrong with GitHub actions recently. nixpkgs-review-gha jobs often get canceled mid-run.
> 
> Could someone help running nixpkgs-review, ideally on some different platforms?
> 
> nixpkgs-review pr 584613 --package-regex="python31[345]Packages.google-auth"
> 
> (You may want to provide `GITHUB_TOKEN` to use the CI eval result artifacts.)

Unfortunately I'm not able to run it on macos runners either for the last week or so.
