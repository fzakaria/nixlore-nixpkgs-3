From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison should be upgraded to 2.51.2
Date: Mon, 19 Nov 2018 20:15:10 +0000
Message-ID: <50255.c440027229@nixpkgs.nixlore.dev>
In-Reply-To: <50255@nixpkgs.nixlore.dev>
References: <50255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50255#issuecomment-440027229
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started working on this but the build for 2.51.2 is broken from https://github.com/bcpierce00/unison/issues/153 A fix was merged but a release hasn't happened yet.

My diff: https://github.com/cyounkins/nixpkgs/commit/8dd5eafe0bada3ede6c90bd135dad5c052c846cc
