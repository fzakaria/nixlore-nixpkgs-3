From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linode-api: init at 4.1.1b2
Date: Tue, 25 Jul 2017 06:43:16 +0000
Message-ID: <27544.c317645027@nixpkgs.nixlore.dev>
In-Reply-To: <27544@nixpkgs.nixlore.dev>
References: <27544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27544#issuecomment-317645027
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good - it appears to me that the module has no tests.

The failures from `unittest` seem to be from where it tries to import each module looking for tests.

I was trying it and:
1. It can import the module OK when I try with python 2.7, 3.4, 3.6.
2. I couldn't work out how to get an OAuth token for my Linode account. The option doesn't appear in my Linode settings ... would you have a link to some instructions?

Cheers
