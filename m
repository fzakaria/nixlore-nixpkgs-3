From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Thu, 27 Apr 2017 15:41:53 +0000
Message-ID: <24476.c297753186@nixpkgs.nixlore.dev>
In-Reply-To: <24476@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#issuecomment-297753186
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

State of this PR: I'll address the feedback soon, but killing nginx makes rebuilds fail. I'll check if we can maybe set some magic systemd service options to fix that (`SuccessExitStatus`).
