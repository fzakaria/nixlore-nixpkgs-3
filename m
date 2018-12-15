From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gcc-arm-embedded: remove"
Date: Sat, 15 Dec 2018 15:50:07 +0000
Message-ID: <52146.c447577726@nixpkgs.nixlore.dev>
In-Reply-To: <52146@nixpkgs.nixlore.dev>
References: <52146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52146#issuecomment-447577726
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vote for a full revert, as some people may still use previous versions. (It is common for embedded projects to break after a gcc upgrade.)
