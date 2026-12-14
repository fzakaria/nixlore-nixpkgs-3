From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badvpn: drop
Date: Mon, 14 Dec 2026 15:26:42 +0000
Message-ID: <601011.c7704138047@nixpkgs.nixlore.dev>
In-Reply-To: <601011@nixpkgs.nixlore.dev>
References: <601011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601011#issuecomment-7704138047
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream abandoning their software is pattern matching?

Yes. Because the question is whether the problems are acutally plausible (not in the suggested usage) and whether they would have good chances to be fixed systematically if not for abandonment (not really)

> I understand the different interpretations, but this PR is exactly working towards less of a mess in mine.

It is a part of work towards increasing the churn and the mess: one can evaluate software for how risky its model is (and what implementation quality looks like), but that needs change rate as low as possible.

> What are you doing towards that goal?

Yours is not a realistic goal given the methods, so I am not lying to users with penny wise fixes while leaving pound-worth issues without even a plausible triage framework.

Your logic is «we need to do something, this is something», creating an illusion that you keep up with the treadmill which does not correspond to any security promises you have resources to make.
