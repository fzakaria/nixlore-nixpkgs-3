From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: symlink all programs that do not need wrapping
Date: Fri, 29 Dec 2017 21:53:54 +0000
Message-ID: <33110.c354504831@nixpkgs.nixlore.dev>
In-Reply-To: <33110@nixpkgs.nixlore.dev>
References: <33110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33110#issuecomment-354504831
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on my experiments with #33167 it looks like this indeed isn't necessary, but haven't yet fixed all regressions so I'll keep it open until I know for sure, at least until #26805 lands.
