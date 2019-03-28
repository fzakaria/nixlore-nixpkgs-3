From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: fix golang support
Date: Thu, 28 Mar 2019 18:54:34 +0000
Message-ID: <57656.c477727273@nixpkgs.nixlore.dev>
In-Reply-To: <57656@nixpkgs.nixlore.dev>
References: <57656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57656#issuecomment-477727273
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. If we're going to cause a mass rebuild by updating patchelf, I think it's be a better idea to update it to the master version instead (since there's no new release). Can you open a PR for that instead?

@edolstra Alternatively, could you release a new patchelf version?
