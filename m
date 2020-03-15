From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] next: override cl-ppcre for next-browser to version bump
Date: Sun, 15 Mar 2020 05:21:37 +0000
Message-ID: <82632.c599169632@nixpkgs.nixlore.dev>
In-Reply-To: <82632@nixpkgs.nixlore.dev>
References: <82632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82632#issuecomment-599169632
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hang on, this doesn't work, seems this fix only overrides the immediate dependency but transitive ones remain old. Will rework
