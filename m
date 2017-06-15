From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage result image created time is "47 years ago".
Date: Thu, 15 Jun 2017 14:05:22 +0000
Message-ID: <26593.c308742207@nixpkgs.nixlore.dev>
In-Reply-To: <26593@nixpkgs.nixlore.dev>
References: <26593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26593#issuecomment-308742207
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timestamp normalization is a general packaging thing, I think it's mostly "expected" to occur. Is it a problem in the context of docker images? (I don't use docker). I suppose a small note saying not to be alarmed by creation dates far in the past wouldn't hurt, at worst it'd be redundant.
