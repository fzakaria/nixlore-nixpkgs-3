From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: store all paths passed in final layer
Date: Wed, 29 Jan 2020 22:06:35 +0000
Message-ID: <78786.c579982835@nixpkgs.nixlore.dev>
In-Reply-To: <78786@nixpkgs.nixlore.dev>
References: <78786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78786#issuecomment-579982835
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a test to the examples list which forces the last layer to have many, and runs a program which would appear in the "bulk" layer? This way we can test it more easily next time.
