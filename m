From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add jo
Date: Fri, 11 Mar 2016 14:10:33 +0000
Message-ID: <13834.c195380462@nixpkgs.nixlore.dev>
In-Reply-To: <13834@nixpkgs.nixlore.dev>
References: <13834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13834#issuecomment-195380462
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markus1189  :+1: This looks much better now.

@joachifm do you know the current state of update walker? I am thinking of opening another pr to remove this tool. Many expressions shipping an `.upstream` file do not seem to use it anymore and the ones who do look like this commit before the rewrite. This might be one of the things which are around since ever and no one dared to remove (or update) it yet.
