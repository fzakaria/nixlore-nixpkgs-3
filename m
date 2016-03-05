From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 05 Mar 2016 18:02:35 +0000
Message-ID: <12895.c192699311@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-192699311
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open question: We would like to bump the bootstrapTools to a current version with gcc 4.9 as mentioned a few times above. How should this be done? I'm seeing links to tarballs.nixos.org and to dropbox (wat?). Where can we put these bootstrap tarballs where URLs don't change and they won't get garbage collected? The current builds from hydra work just fine, we tested those already.

@domenkozar Should we maybe bump these for 16.03?
