From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl{,1_1_0} update (1.0.2o, 1.1.0h)
Date: Wed, 28 Mar 2018 14:09:05 +0000
Message-ID: <37931.c376900217@nixpkgs.nixlore.dev>
In-Reply-To: <37931@nixpkgs.nixlore.dev>
References: <37931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37931#issuecomment-376900217
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I'd love to have that as habit within our security patches process but we haven't done that in ~8 months. There were only three announcements so far (https://github.com/NixOS/security-advisories/tree/master/2017). Unless I am missing something.

Given the relative low severity of the issues addressed within this MR I doubt this is a good candidate to restart that process. On the other hand we must start somewhere :-)

Ideally, if we decide to have announcements again, we should put the required information into the PR or (even better IMO) into the commit messages. Some tooling to pre-fill such an announcement would be nice. We should include commit hashes and some information about that status in the relevant release channel (if available yet).

The announcement then would be a (concatenated) list of commit message +/- some header & footer.

We should probably have some common sense (not strictly a policy in some kind of RFC…) about which branches warrant security announcements. Most distributions stick to stable releases. Announcing everything that has been fixed on master might come across as spam.

My reply is becoming off-topic in here… Feel free to hit me on IRC (`andi-`) if you want to discuss this further.
