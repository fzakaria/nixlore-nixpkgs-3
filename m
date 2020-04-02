From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 7.2.0 -> 7.3.0
Date: Thu, 02 Apr 2020 23:11:45 +0000
Message-ID: <84080.c608138736@nixpkgs.nixlore.dev>
In-Reply-To: <84080@nixpkgs.nixlore.dev>
References: <84080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84080#issuecomment-608138736
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how it meaningfully interferes with revert or bisect

If you need to revert, you cannot revert only functional changes, but you'll also revert refactoring.
