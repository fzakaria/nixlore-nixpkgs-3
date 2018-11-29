From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Thu, 29 Nov 2018 21:57:52 +0000
Message-ID: <51047.r180034826@nixpkgs.nixlore.dev>
In-Reply-To: <51047@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#pullrequestreview-180034826
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Don't worry about sandboxing in this case, darwin + frameworks currently don't work properly when sandboxing is enabled. (Builds that don't depend on those work fine tho)

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
