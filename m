From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Tue, 24 May 2016 19:40:04 +0000
Message-ID: <15596.c221379845@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-221379845
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yes, that was it. I've been using it for a couple days and found no issues so far. The warnings also do not appear on my system.
EDIT: It seem the path is verified the first time it's sourced, when the existing environment it's passed to the shell it's not; so the warning only appear in a login shell.
@layus Thanks, I've added your changes.
