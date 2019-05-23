From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: 0.11.13 -> 0.11.14 & 0.12.0-rc1 -> 0.12.0
Date: Thu, 23 May 2019 12:54:12 +0000
Message-ID: <61939.c495206034@nixpkgs.nixlore.dev>
In-Reply-To: <61939@nixpkgs.nixlore.dev>
References: <61939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61939#issuecomment-495206034
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builds on `x86_64-darwin` look to be failing due to some resource exhaustion instead of a broken build. It builds successfully on my Macbook so this should be safe to merge.
