From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Sat, 24 Apr 2021 12:11:31 +0000
Message-ID: <68518.c826083691@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-826083691
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it stresses me to see that this is still not solved. we have rules, but prs following the rules are rejected because the rules are no good

nixpkgs is a mess and i can't clean it up :/

maybe the RFC process could help us to decide on a rule

there are arguments against unstable in pname (nix-env breakes)
if unstable is better a prefix or suffx to version might be subjective, so we might just vote what feels better if we don't find objective arguments...
maybe we can remove unstable alltogether because YYYY-MM-DD is clearly not an official release (is there a case where it is? https://calver.org/ uses dots)

anyone want to bring this forward?
