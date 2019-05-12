From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servant-auth-server: fix darwin build
Date: Sun, 12 May 2019 16:37:57 +0000
Message-ID: <61383.c491610332@nixpkgs.nixlore.dev>
In-Reply-To: <61383@nixpkgs.nixlore.dev>
References: <61383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61383#issuecomment-491610332
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like something is messed up with finding /usr/bin/security. I thought it was able to find it correctly?
