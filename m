From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Fri, 22 May 2020 07:49:11 +0000
Message-ID: <82743.r416701661@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#pullrequestreview-416701661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation needs a bit of work. I'd summarize this feature with

**$feature allows module users to define values for options that have not been declared explicitly by the module author.**

The new term 'fallback _typing_' does not give me a clue that I need that feature when I want to allow arbitrary _options_. This feature is more about modules than types in my view (besides options of course).

The docs read like you're describing a change, like you would in an rfc or a commit message. Could you write it as though it has always existed? That way it's easier to be straight to the point.
If you start the section in the manual with a brief description of the feature, you'll help the reader quite a lot. You could use a sentence like the highlighted one above.
