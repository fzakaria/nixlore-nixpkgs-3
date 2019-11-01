From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages: remove global v8 pinning
Date: Fri, 01 Nov 2019 22:02:03 +0000
Message-ID: <72419.c548965836@nixpkgs.nixlore.dev>
In-Reply-To: <72419@nixpkgs.nixlore.dev>
References: <72419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72419#issuecomment-548965836
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

therubyracer may not be referenced elsewhere, but it’s used by a large number of Rails applications — I suspect everybody using NixOS to do Rails development would complain if we dropped build support for it.
