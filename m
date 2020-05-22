From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with deps in build-bazel-package
Date: Fri, 22 May 2020 06:29:29 +0000
Message-ID: <87922.c632513523@nixpkgs.nixlore.dev>
In-Reply-To: <87922@nixpkgs.nixlore.dev>
References: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-632513523
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva I would be more inclined to believe that it's a TensorFlow bug, and that it exists because `fetch` without flags is probably not as frequently used as `build` with flags.
