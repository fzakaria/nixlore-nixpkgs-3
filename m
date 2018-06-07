From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 07 Jun 2018 21:29:36 +0000
Message-ID: <39580.c395571365@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395571365
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you recall from my original issue, I was extremely wary of getting too many of these options. I basically proposed very high-level "headless" ones and nothing else, because the chances of arbitrary combinations (with exponential possibilities) working is pretty low IMO, and will cause massive rebuilds where people will only realize they don't work after waiting 5 hours.

Anyway, I like that you're doing this, but I'd be very careful and considered about which flags we want to put in there. I could imagine one or two maybe being supported nicely, but too many more and folks will just lose faith in the mechanism after it breaks too often.
