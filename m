From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS tests: Wait for shell for 10x longer (50m)
Date: Tue, 30 Oct 2018 08:25:33 +0000
Message-ID: <49441.c434211865@nixpkgs.nixlore.dev>
In-Reply-To: <49441@nixpkgs.nixlore.dev>
References: <49441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49441#issuecomment-434211865
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it's a lead based solely on the timing of the commits. I can't reproduce any change in the behaviour locally with any timeout with/without the backdoor commit. Of course, it's really difficult to replicate the conditions on the builder machines realistically, but I'd like to have something slightly more solid than hand-waving. Mind, whether we do the timeout test first or the backdoor test makes little difference to me. I just want more data, and either helps. :)
