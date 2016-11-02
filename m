From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Wed, 02 Nov 2016 13:19:07 +0000
Message-ID: <19973.c257861417@nixpkgs.nixlore.dev>
In-Reply-To: <19973@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#issuecomment-257861417
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile #19980 was merged but while it set `nodejs` to 6.x `nodePackages` was left to the 4.x packages. I changed this in this PR now. 

Perhaps this should be fixed separately already though. Unless I am missing something this is definitely wrong.
