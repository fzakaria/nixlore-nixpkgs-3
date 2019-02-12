From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 06:51:36 +0000
Message-ID: <17126.c462638702@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462638702
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto: I did not say to hide free software by default. Not sure if you're confused or those are typos.

The default should be to allow users to access all software, since something they want could require it. The distinction between free and nonFree is only a problem for users who ban nonFree on the principle of:

1. Philosophy, or
2. Security (their own personal machine)

NixOS should not "do a better job" of making this little annoying detail more annoying for new users. They need to get rid of it. Apply the principles of design that Dieter Rams used: "Less but better". Users who are concerned about the debate between nonFree and Free software will GO LOOKING for this setting. New users don't care about this topic and shouldn't be required to think about it.
