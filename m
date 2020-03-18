From: "talkara" <talkara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/fetchgitlab: enable to pass private_token as an option
Date: Wed, 18 Mar 2020 06:19:45 +0000
Message-ID: <82804.c600445286@nixpkgs.nixlore.dev>
In-Reply-To: <82804@nixpkgs.nixlore.dev>
References: <82804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82804#issuecomment-600445286
X-GitHub-Login: talkara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our use case is providing token from environment variable like:

`token = builtins.getEnv "GITLAB_PERSONAL_ACCESS_TOKEN";`

Does this protect the token from the world?

I would appreciate some instructions how this should be implemented here.
