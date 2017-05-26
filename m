From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add composeExtensions for composing extension functions
Date: Fri, 26 May 2017 15:49:32 +0000
Message-ID: <24716.c304318070@nixpkgs.nixlore.dev>
In-Reply-To: <24716@nixpkgs.nixlore.dev>
References: <24716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24716#issuecomment-304318070
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah I just recently wrote this not knowing it was added. It took me a couple attempts, but then I fixed it by proving the monoid https://gist.github.com/Ericson2314/ab120ccce04ac41b2ec2bec11fda3879 . I'm not sure which of machine-checked tests or hand-written proof is better for inclusion in Nixpkgs, but rest assured this PR is correct :grinning: .
