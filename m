From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crystal makes it into the closure of applications built using it
Date: Thu, 08 Nov 2018 09:31:21 +0000
Message-ID: <48194.c436930223@nixpkgs.nixlore.dev>
In-Reply-To: <48194@nixpkgs.nixlore.dev>
References: <48194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48194#issuecomment-436930223
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can fix this using ```removeReferencesTo``` when building something using crystal. I think the way to handle this is to create a builder for crystal programs that does that for you.
