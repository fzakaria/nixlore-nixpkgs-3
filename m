From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Wed, 08 Nov 2017 18:23:11 +0000
Message-ID: <31358.c342909762@nixpkgs.nixlore.dev>
In-Reply-To: <31358@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#issuecomment-342909762
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann pointed out that bash is pretty good at substitutions, so let's try that instead. >_>

The only outstanding issue is really the createrole where single quotes will cause issues.
