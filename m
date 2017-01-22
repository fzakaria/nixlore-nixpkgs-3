From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Disable conntrack helper autoloading by default
Date: Sun, 22 Jan 2017 17:42:27 +0000
Message-ID: <22034.c274345882@nixpkgs.nixlore.dev>
In-Reply-To: <22034@nixpkgs.nixlore.dev>
References: <22034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22034#issuecomment-274345882
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One moment -- why won't we enable conntrack helper in the test instead to check if it wotks?

I thought about it but this would be another test actually. We also want to test if they're disabled. I wasn't really in the mood to create another test, but after thinking about it some more, I'll add one before merging this. Thanks.
