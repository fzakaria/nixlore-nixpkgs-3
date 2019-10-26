From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 19.09: Nodejs backport
Date: Sat, 26 Oct 2019 14:41:48 +0000
Message-ID: <71902.c546608960@nixpkgs.nixlore.dev>
In-Reply-To: <71902@nixpkgs.nixlore.dev>
References: <71902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71902#issuecomment-546608960
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nodejs-10_x can safely backported, however nodejs-12_x needs https://github.com/NixOS/nixpkgs/pull/68748 and probably needs to go to `staging-19.09`
