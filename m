From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to cgroupsv2
Date: Fri, 04 Dec 2020 09:17:22 +0000
Message-ID: <73800.c738668930@nixpkgs.nixlore.dev>
In-Reply-To: <73800@nixpkgs.nixlore.dev>
References: <73800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73800#issuecomment-738668930
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was brought up in the original PR.  We poked the maintainer of the module for feedback and advice but they removed themselves from review.  I interpreted that as "This is not a blocker"

I don't think we can realistically keep supporting hideProcessInformation.  But I'm fine merging a PR fallling back to cgroupsv1 when it's enabled  (Just like we do with the docker module).  You mind making one?
