From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] buildFHSUserEnv: use runScript in env
Date: Sat, 26 Jan 2019 09:34:08 +0000
Message-ID: <54565.c457816967@nixpkgs.nixlore.dev>
In-Reply-To: <54565@nixpkgs.nixlore.dev>
References: <54565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54565#issuecomment-457816967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked it with the -x option to get a reference to the original commit.
This is what we do for all backports:

[detached HEAD a4ee02f835c] buildFHSUserEnv: use runScript in env (#49077)
 Author: Kristoffer Søholm <k.soeholm@gmail.com>
 Date: Tue Oct 30 22:47:08 2018 +0100
 1 file changed, 1 insertion(+), 1 deletion(-)
