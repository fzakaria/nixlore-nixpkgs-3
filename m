From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 2016-06-09 -> 1.0.0-beta1
Date: Wed, 27 Feb 2019 02:17:13 +0000
Message-ID: <52624.c467696190@nixpkgs.nixlore.dev>
In-Reply-To: <52624@nixpkgs.nixlore.dev>
References: <52624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52624#issuecomment-467696190
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm they do plan to migrate to it as soon as it will be stable. Date releases are not "stable", it's that the project has been in alpha all this time, and those were just some arbitrary reference points. And the version that we have in nixpkgs is not even one of those reference points. And it is not known when the 1.0.0 will be released. Basically without this PR we are leaving nixpkgs with an arbitrary alpha version that is 2.5 years old. I understand that after 1.0.0 release it will make sense to have only semver stable releases in nixpkgs, but until 1.0.0 is out, I think it is most reasonable to use this one.
