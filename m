From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Thu, 13 Sep 2018 22:17:56 +0000
Message-ID: <45960.c421170734@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-421170734
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `nixpkgs.julia_10.x86_64-linux` and `nixpkgs.julia_07.x86_64-linux` should now build properly. The last hydra failures were for a timeout. I can build both versions locally on the 18.09 release branch.
