From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.31.0 -> ... -> 0.35.0
Date: Fri, 07 Jun 2019 03:15:58 +0000
Message-ID: <61203.c499742824@nixpkgs.nixlore.dev>
In-Reply-To: <61203@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203#issuecomment-499742824
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce import problem, and seems to work fine in deployments (unless we've decoupled it from nginx module's enableACME).

Not sure how to resolve-- any thoughts? If I get a chance I'll see if our acme test does indeed include executing this, which would at least give some positive indicator things are okay :).
