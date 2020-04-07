From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_0_26: Unbreak build on Darwin
Date: Tue, 07 Apr 2020 19:17:47 +0000
Message-ID: <84614.c610572098@nixpkgs.nixlore.dev>
In-Reply-To: <84614@nixpkgs.nixlore.dev>
References: <84614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84614#issuecomment-610572098
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikesperber It looks like you are on a right track. How about we apply d1ee615f1cb48a193bbe194adced53ecb7395d8e to stay consistent with the other expressions?
