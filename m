From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make local udev rules higher prioritized
Date: Mon, 22 Feb 2016 21:50:49 +0000
Message-ID: <13059.c187402202@nixpkgs.nixlore.dev>
In-Reply-To: <13059@nixpkgs.nixlore.dev>
References: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059#issuecomment-187402202
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, well -- truth be told I haven't seen much udev rules, so if pre-rules are not that much of a common case (the only one I've seen is your example), I think leaving just one option is better. Okay, let's do this! I'll add corresponding entries to the changelog.
