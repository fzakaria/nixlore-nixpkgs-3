From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sat, 24 Nov 2018 23:21:49 +0000
Message-ID: <47932.c441403108@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-441403108
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rprije assuming its exactly the same problem, you could cherry pick the fix: https://github.com/NixOS/nixpkgs/commit/c7fa58f6b391625171c1aec7d636d89d7e280360

It probably should have been backported.
