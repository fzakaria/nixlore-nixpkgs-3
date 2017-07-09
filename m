From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Sun, 09 Jul 2017 09:35:30 +0000
Message-ID: <10539.c313909368@nixpkgs.nixlore.dev>
In-Reply-To: <10539@nixpkgs.nixlore.dev>
References: <10539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10539#issuecomment-313909368
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Despite this being a one line change, I am not convinced of its correctness and this has to do with the specification of the function mentioning that it needs to work for tar and zip and you only talk about zip files. 

In order to move this forward, please articulate the specific problem that this will solve and how it solves this. 

When there is no feedback within three months, I am going to ask someone to close this PR.
