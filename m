From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 19:53:27 +0000
Message-ID: <36842.c372796817@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-372796817
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: two instances of the same pattern: unfortunately, most of the X stuff gets repeated even with two tests…

I do agree that the current API doesn't exist, neither is there any documentation of this non-existent object. This has to be fixed before merging. Still, I don't think Nixpgs manual entries should be added at this step, because of their high visibility — some period of use by early adopters should happen _before_ advertising something in the manual.
