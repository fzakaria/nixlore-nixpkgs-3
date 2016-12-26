From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxMac: fixed main compile on 10.6
Date: Mon, 26 Dec 2016 22:43:03 +0000
Message-ID: <21410.c269246679@nixpkgs.nixlore.dev>
In-Reply-To: <21410@nixpkgs.nixlore.dev>
References: <21410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21410#issuecomment-269246679
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 we might just want to grab this framework file, compile against it, and then delete it. Otherwise, we may install multiple versions of `apple-sdk`.
