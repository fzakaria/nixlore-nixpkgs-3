From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 5: fails to parse newer iostat output
Date: Thu, 24 May 2018 15:12:05 +0000
Message-ID: <40103.c391751145@nixpkgs.nixlore.dev>
In-Reply-To: <40103@nixpkgs.nixlore.dev>
References: <40103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40103#issuecomment-391751145
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bflyblue I'd like to have a fix that can be included in 18.03 without having to wait for 18.09 (we prefer to use as few packages from unstable in production), so I'm wondering if a version upgrade would be applied to 18.03 if it fixes an issue.

Maybe it makes sense to just do both. One PR (first) that adds a patch to the existing version (this should be backportable), and then a second one with a version bump.
