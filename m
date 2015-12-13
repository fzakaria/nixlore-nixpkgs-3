From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updates to ClamAV
Date: Sun, 13 Dec 2015 15:15:52 +0000
Message-ID: <11661.c164267456@nixpkgs.nixlore.dev>
In-Reply-To: <11661@nixpkgs.nixlore.dev>
References: <11661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11661#issuecomment-164267456
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @jagajaga 

The commits are squashed but I kept the `Fix indentation` commit separate, to keep the diffs between different revisions more readable. It gets difficult to see exactly which changes were made if indentation changes are also included in a diff.

The code is now also using `mkEnableOption`.
