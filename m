From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 16:31:04 +0000
Message-ID: <76653.c614759152@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-614759152
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I rebased and moved/renamed some further libraries: https://github.com/turion/nixpkgs/tree/agda-rework
> 
> Have you tried building that, I believe it won't work as this pulls the `*.agda-lib` name from `pname` by default.

Yes, the standard library still builds after renaming. But I agree your convention is the better one.
