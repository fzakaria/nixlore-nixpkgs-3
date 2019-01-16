From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gap: install libgap, add packageSet option
Date: Wed, 16 Jan 2019 23:30:27 +0000
Message-ID: <54127.c454984096@nixpkgs.nixlore.dev>
In-Reply-To: <54127@nixpkgs.nixlore.dev>
References: <54127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54127#issuecomment-454984096
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, gap now defaults to keep only standard packages instead of all packages. That is way less radical than my approach in #38754 and still saves 1G of space.
