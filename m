From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 11:52:13 +0000
Message-ID: <43825.c406790443@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406790443
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux/BSD/macOS will likely behave quite similar and I think they adhere to the `lib`... convention, except for frameworks on macOS, but that’s a whole different story with different linker flags and all.

Windows is a completely different beast though. And also often sticks the `.dll`s into `bin`.  I would just ignore windows for now until we have a unified approach for windows.
