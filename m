From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: store all paths passed in final layer
Date: Thu, 30 Jan 2020 09:50:58 +0000
Message-ID: <78786.c580173517@nixpkgs.nixlore.dev>
In-Reply-To: <78786@nixpkgs.nixlore.dev>
References: <78786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78786#issuecomment-580173517
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purefn Thanks for you quick fix!
The test is not working as expected. 
It will be easier to write it when https://github.com/NixOS/nixpkgs/pull/78834 is merged since we could build an image with 2 layers.

If we want to quickly fix this issue, we could only merge the  fix (without the test) and I could work on a test tomorrow, once #78834 is merged.
