From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Wed, 13 Nov 2019 11:44:49 +0000
Message-ID: <73309.c553368076@nixpkgs.nixlore.dev>
In-Reply-To: <73309@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#issuecomment-553368076
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I do apologize for the build issues you have with bazel 1.0, I did the upgrade without ensuring that dependencies are working. I won't do that issue again. Eventually we'll solve `tensorflow` build, but I think that's unrelated to the current pull request.

@flokli I applied the changes you suggested.
