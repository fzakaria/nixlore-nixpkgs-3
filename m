From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 12:32:09 +0000
Message-ID: <82461.c598698181@nixpkgs.nixlore.dev>
In-Reply-To: <82461@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#issuecomment-598698181
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Good point, but I think it might be okay, because from now on, as soon as people add themselves with a missing `githubId` they will get the error. This works as long as people don't change their username in the short amount of time from writing `github` to writing `githubId`.

I think the only thing to worry about is the current PRs that don't add a `githubId`. But if they get merged, master will throw the eval error, at which point we can resolve it manually until none are left anymore.
