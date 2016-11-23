From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Wed, 23 Nov 2016 17:23:52 +0000
Message-ID: <20631.c262579027@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262579027
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor does this work better? The first patch is specifically to allow CUDA 8.0 to compile with OpenCV 3.1.0; the second, to allow for the detection of different (later-gen) graphics cards
