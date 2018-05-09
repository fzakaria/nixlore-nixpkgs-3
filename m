From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Test Failures (ZTF) for NixOS 18.09
Date: Wed, 09 May 2018 11:15:39 +0000
Message-ID: <40145.c387706006@nixpkgs.nixlore.dev>
In-Reply-To: <40145@nixpkgs.nixlore.dev>
References: <40145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40145#issuecomment-387706006
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for your feedback. Considering the valid concerns raised, let's try to improve our test set without adopting a strict policy first. I have started to investigate and fix currently failing tests.

> And we may consider adding (currently) reliable tests to release blockers, especially those that test something "important".

Let's do that for 18.09 after some cleanup.
