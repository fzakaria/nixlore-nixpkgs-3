From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make wrapGAppsHook & co. idempotent
Date: Thu, 14 Mar 2019 19:51:47 +0000
Message-ID: <57638.c473033587@nixpkgs.nixlore.dev>
In-Reply-To: <57638@nixpkgs.nixlore.dev>
References: <57638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57638#issuecomment-473033587
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would also need to do the same for `makeWrapper`, or change how the `gappsWrapperArgs`.

Also how would it behave when we want to prioritize certain dirs (own first)
