From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove 7f
Date: Tue, 05 Jan 2016 07:39:37 +0000
Message-ID: <12151.c168924818@nixpkgs.nixlore.dev>
In-Reply-To: <12151@nixpkgs.nixlore.dev>
References: <12151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12151#issuecomment-168924818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO starting package names with numbers is a bad practice, and "7f" will confuse even some human readers. (What is _node-7f-1.1.3_?)

There's also an option to somehow make 7f `lowPrio` so it won't be considered.
