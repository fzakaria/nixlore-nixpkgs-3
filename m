From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: update to 1.6.0
Date: Fri, 26 Feb 2016 11:31:27 +0000
Message-ID: <6694.c189232404@nixpkgs.nixlore.dev>
In-Reply-To: <6694@nixpkgs.nixlore.dev>
References: <6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6694#issuecomment-189232404
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am (#10047). We have to modify the Arduino installation so it does not fetch dependencies while in build phase.
Version 1.0.6 is very old. The versions above 1.6.4 have a board manager which can install tools for other boards (not just Arduino).
