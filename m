From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Archive fetched by fetchFromGitHub is unpacked regardless of hash check
Date: Thu, 20 Jun 2019 13:26:37 +0000
Message-ID: <63564.c504025061@nixpkgs.nixlore.dev>
In-Reply-To: <63564@nixpkgs.nixlore.dev>
References: <63564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63564#issuecomment-504025061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but a lot of packages use `fetchFromGitHub`, so I still think this needs to be addressed, unless there is a plan to remove `fetchFromGitHub` entirely.
Other methods that use `fetchzip` should be considered for this too where applicable.
I think you should re-open this, it's still a glaring vulnerability.
