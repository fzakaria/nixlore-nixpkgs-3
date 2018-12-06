From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: fix version schema
Date: Thu, 06 Dec 2018 13:17:57 +0000
Message-ID: <51423.c444867498@nixpkgs.nixlore.dev>
In-Reply-To: <51423@nixpkgs.nixlore.dev>
References: <51423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51423#issuecomment-444867498
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>From looking at the changes I can discern that version now matches nixpkgs guidelines.

It's just that. It don't fixes any technical issue.

>Though that has unintended issues for nix-env users apparently.

What do you mean? Something with comparing the versions? Even when it would be a breaking change, i think it would be OK in master.
