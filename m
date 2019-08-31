From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Sat, 31 Aug 2019 15:52:19 +0000
Message-ID: <67836.c526841255@nixpkgs.nixlore.dev>
In-Reply-To: <67836@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#issuecomment-526841255
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative I see is putting each tool in an own derivation, but using a generic expression for them. Do you think that's preferable?
