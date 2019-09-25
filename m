From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Wed, 25 Sep 2019 14:21:56 +0000
Message-ID: <67749.r293116218@nixpkgs.nixlore.dev>
In-Reply-To: <67749@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#pullrequestreview-293116218
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Even though `tgt` is still maintained, it looks like `targetcli` is more or less a replacement:

- https://lwn.net/Articles/424004/
- https://groveronline.com/2012/11/tgtd-lio-in-rhel-7/

Yes, it does look like we can use the JSON config to declaratively configure it. I wasn't aware of that before. I'll try that.
Alright, I'm for having `targetcli` as NixOS' default iSCSI toolchain.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
