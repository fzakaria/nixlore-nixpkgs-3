From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Fri, 26 Oct 2018 16:47:02 +0000
Message-ID: <41440.c433471923@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-433471923
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wmertens,
That's exactly what I was trying to explain before, glad you figured it out ;-)
I was kind of hoping the poolConfig could be a string or an attribute set to keep bc compatibility, and would be converted to an attribute set ONLY if it was passed as string (instead of the expected set).

Thanks again for looking into this!

Erik aka 4levels
