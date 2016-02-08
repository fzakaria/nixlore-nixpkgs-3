From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws_shell: init at 0.1.0
Date: Mon, 08 Feb 2016 01:31:04 +0000
Message-ID: <12824.c181154491@nixpkgs.nixlore.dev>
In-Reply-To: <12824@nixpkgs.nixlore.dev>
References: <12824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12824#issuecomment-181154491
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Yes, multiple versions is something I'd like to avoid as well, though the upstream repo has had an issue open to support a later release for prompt-toolkit for more than a month now and it still hasn't been addressed.

Otherwise, I've made a few of the changes, including the mock addition and and src fetch url change, just checking out now why the build is still failing.
