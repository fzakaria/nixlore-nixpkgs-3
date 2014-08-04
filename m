From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon ec2: Make fetch-ec2-data more robust
Date: Mon, 04 Aug 2014 09:33:41 +0000
Message-ID: <3406.c51036288@nixpkgs.nixlore.dev>
In-Reply-To: <3406@nixpkgs.nixlore.dev>
References: <3406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3406#issuecomment-51036288
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@proger Added `-q` to wget command.

@edolstra As this doesn't seem to be easily fixable with curl (if we don't want to implement the retry logic in bash), are you OK merging this?
