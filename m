From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 15:26:03 +0000
Message-ID: <21437.c269339988@nixpkgs.nixlore.dev>
In-Reply-To: <21437@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#issuecomment-269339988
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated joblib to the latest version. Can you check whether that one builds?

Unfortunately the environment variable is ignored, and `nose` even ran the test when I renamed it so I had to resort to `sed` as well.
