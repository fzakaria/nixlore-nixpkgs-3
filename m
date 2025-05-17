From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sat, 17 May 2025 12:26:19 +0000
Message-ID: <61575.c2888359874@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2888359874
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the main question is: Do we consider this as "broken, we didn't achieve our goal of fully static, yet" or is this actually generally OK for `pkgsStatic`?

To me this is a clear bug. It's not called pkgsSmallForDockerImages.  The shared module case I think is less clear, but so far the approach we've taken is to not support it.
