From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Thu, 05 Dec 2019 22:01:50 +0000
Message-ID: <73741.c562338380@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-562338380
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently also bump gitlab versions on 19.09 the same as we do on master (mostly due to lack of manpower, even though gitlab provides stable releases), so I assume it's even more fine to do with gitea as well, if they don't even provide stable releases.

@etu, can you cherry-pick #75066 into here?
