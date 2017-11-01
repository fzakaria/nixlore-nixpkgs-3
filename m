From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos docs: add release manager section
Date: Wed, 01 Nov 2017 13:33:41 +0000
Message-ID: <31064.c341107060@nixpkgs.nixlore.dev>
In-Reply-To: <31064@nixpkgs.nixlore.dev>
References: <31064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31064#issuecomment-341107060
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see RFCs mainly as a communication tool that helps us reach consensus on bigger items. Once a RFC has been merged it means that we agree on the direction and the implementation should happen elsewhere. I don't think that the RFC should be mutated afterwards, except to correct metadata (to add the forward-reference to the implementation PR).

What it means in practice is that usually the body of the proposal contains useful information that would get duplicated elsewhere and keep evolving in the repo where the actual work is happening. In that regard the RFC would only be useful as a reference shortly after the RFC has been accepted.

Back-references to the RFC aren't really necessary. I would probably only reference it in the implementation PR to help reviewers understand the context but that's it.
