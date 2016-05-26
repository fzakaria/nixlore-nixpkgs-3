From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport facetimehd updates to 16.03
Date: Thu, 26 May 2016 04:36:48 +0000
Message-ID: <15708.c221775457@nixpkgs.nixlore.dev>
In-Reply-To: <15708@nixpkgs.nixlore.dev>
References: <15708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15708#issuecomment-221775457
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @grahamc Thanks for these updates! And sorry I didn't realize that we add newer kernels on stable.

I'm OK in updating the firmware as long it works on 4.4 later ie.
1. test skype,hangouts
2. journalctl -f
3. close lid
4. open lid (and maybe press a key)
5. see if the module loads back (apps using the camera wont recover and will have to be restarted)

Also, I would love to have you as a co-maintainer for this if you dont mind ;-)

I only have access to a MacBookPro11,3 and having more people test other hardware would be great.
