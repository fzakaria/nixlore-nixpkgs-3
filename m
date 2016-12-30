From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riemann-tools service could use more options
Date: Fri, 30 Dec 2016 20:38:36 +0000
Message-ID: <21506.c269819266@nixpkgs.nixlore.dev>
In-Reply-To: <21506@nixpkgs.nixlore.dev>
References: <21506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21506#issuecomment-269819266
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the "annoying" point: As a NixOS user, don't I *want* my build to
fail if a Nix upgrade introduces a new version of some software that
doesn't work with my previous options? Isn't failure at runtime more
annoying?

Yes, that's true. In a way, that's the ideal situation (given "endless" manpower to maintain NixOS). But unless the module has full test coverage (for all options), I think configuration incompatibilities will be detected by end users at runtime, not buildtime. (The only way to verify the command line options is to try them.)
