From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd service is broken on nixos-unstable
Date: Sat, 18 Jan 2020 10:07:50 +0000
Message-ID: <77778.c575884939@nixpkgs.nixlore.dev>
In-Reply-To: <77778@nixpkgs.nixlore.dev>
References: <77778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77778#issuecomment-575884939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I believe we should revert the #74656 PR for now. Another option would be to use the master version of current `fprintd` but I believe that should not be a perfect idea. I'm monitoring closely the activity on upstream, and it seems that they are [thinking about releasing a 1.90.1](https://gitlab.freedesktop.org/libfprint/fprintd/merge_requests/19) version of `fprintd`.
