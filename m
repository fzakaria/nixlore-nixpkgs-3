From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix #21745, preserve container connectivity when the bridge changes
Date: Sun, 26 Mar 2017 14:42:24 +0000
Message-ID: <22850.c289288707@nixpkgs.nixlore.dev>
In-Reply-To: <22850@nixpkgs.nixlore.dev>
References: <22850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22850#issuecomment-289288707
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, as we didn't get any other feedback and I did some testing, I think we will go with this approach.

It's a bit sad that this won't work when changing the status of RSTP, but documenting this fact will suffice IMHO.
