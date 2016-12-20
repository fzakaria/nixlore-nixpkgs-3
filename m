From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove uses of gzip that might capture build time
Date: Tue, 20 Dec 2016 14:45:32 +0000
Message-ID: <21306.c268260702@nixpkgs.nixlore.dev>
In-Reply-To: <21306@nixpkgs.nixlore.dev>
References: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306#issuecomment-268260702
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this solving an issue we have? If it's really an issue it seems fragile to depend on patching all the invocation of gzip, it might be easier to patch gzip to remove that feature and provide that gzip flavor at build time.
