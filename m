From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpod: drop pygobject2
Date: Thu, 12 Dec 2019 11:52:11 +0000
Message-ID: <75555.c564975710@nixpkgs.nixlore.dev>
In-Reply-To: <75555@nixpkgs.nixlore.dev>
References: <75555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75555#issuecomment-564975710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, they still have the pygobject2 import in the code:

https://github.com/gpodder/gpodder/blob/30586eb29cb42b6aad33deeb9ef8370deff37af9/src/gpodder/sync.py#L47
