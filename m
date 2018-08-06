From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Mon, 06 Aug 2018 14:43:11 +0000
Message-ID: <29441.r143603136@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#pullrequestreview-143603136
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, a final review. Took more time to actually take in the changed code, and not just run it.

I'm asking for release notes as this removes options. I do understand that it is dubious they worked in the first place, so it may be hard to write such notes. If you can't write-up any notes, you can reply with everything you have in mind with those options and I'll try to write-up something appropriate.

* * *

I would like to add that I called for help for testing with yubikey hardware on the IRC channel, but I have low hopes about that. Searching on google finds about zero users having this option set within public configs. The only user having said option active is within a configuration untouched since 2014.

Finally, it looks like the previous maintainer of that code left around 2014, recently removed itself from maintainers. It's possible that *changes between then and now* caused the code to rot.
