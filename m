From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jekyll: 3.0.1 -> 3.4.1
Date: Sat, 04 Mar 2017 04:31:25 +0000
Message-ID: <23471.c284126614@nixpkgs.nixlore.dev>
In-Reply-To: <23471@nixpkgs.nixlore.dev>
References: <23471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23471#issuecomment-284126614
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to not be able to do what we want. The problem seems to be a standard one: how to get files at 0644 and directories at 0755. I don't know if this can be done beautifully enough to upstream. Might have to stick with patching in nix.
