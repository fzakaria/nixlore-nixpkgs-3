From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix build on Darwin
Date: Thu, 07 Mar 2019 15:24:58 +0000
Message-ID: <57023.c470569251@nixpkgs.nixlore.dev>
In-Reply-To: <57023@nixpkgs.nixlore.dev>
References: <57023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57023#issuecomment-470569251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg should be ok to have this flag everywhere, if it only disables debug symbols, which we strip in `fixupPhase` anyway.
