From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocl-icd: 2.2.10 -> 2.2.12 and move to GitHub
Date: Mon, 04 May 2020 16:15:02 +0000
Message-ID: <64201.c623559961@nixpkgs.nixlore.dev>
In-Reply-To: <64201@nixpkgs.nixlore.dev>
References: <64201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64201#issuecomment-623559961
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming can you rebase & fix merge conflicts?
I'm with @matthiasbeyer that you should just check out the versioned tag if possible. The doc fixes don't really buy you much unless they're user-facing (no idea if they actually are). If you choose to check out a specific commit, the version should probably be changed to ``unstable-YYYY.MM.DD``
