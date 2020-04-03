From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Fri, 03 Apr 2020 15:45:50 +0000
Message-ID: <84158.c608515372@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#issuecomment-608515372
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work! Haven't tried it yet, but this is definitely nice to have.

On stage 1, I think we may need to use the systemd integration more for this to work with plymouth. I'm not sure what this takes, but it had been brought up at one point.

Related to https://github.com/NixOS/nixpkgs/issues/26722 and https://github.com/NixOS/nixpkgs/issues/44965
