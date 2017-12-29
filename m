From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pelican: Disable pandoc support for now
Date: Fri, 29 Dec 2017 17:23:43 +0000
Message-ID: <33175.c354474772@nixpkgs.nixlore.dev>
In-Reply-To: <33175@nixpkgs.nixlore.dev>
References: <33175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33175#issuecomment-354474772
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did it even work? During build-time it can find pandoc but afterwards it won't because it will no longer have any reference to it.
