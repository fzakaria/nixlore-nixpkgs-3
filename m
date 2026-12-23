From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] nixos/wrappers: adopt, add more tests
Date: Wed, 23 Dec 2026 13:11:55 +0000
Message-ID: <605470.r6479810680@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470#pullrequestreview-6479810680
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223131155.uXR9LFNqw6qMs5CC_UoBXSU5Ych_M6tZTJZeJMRH_CU@z>

Approved.

> TODO: should this be a channel blocker?

Considering how wrappers are (unfortunately) security-critical due to what they do, I'd say yes.

The comment below is more of an fyi, don't have strong feelings whether you want to address it for this PR.

Do you want to await the other fix hitting the channels or should we merge this batch already?

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
