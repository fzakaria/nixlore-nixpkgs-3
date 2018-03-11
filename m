From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: generalize binary test checkbox
Date: Sun, 11 Mar 2018 09:36:49 +0000
Message-ID: <36786.c372101873@nixpkgs.nixlore.dev>
In-Reply-To: <36786@nixpkgs.nixlore.dev>
References: <36786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36786#issuecomment-372101873
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A longer term observation: for many libraries we have a primary executable reverse dependency in Nixpkgs, though. And testing just the main use case is definitely faster than a full `nox-review wip`. Should we open an issue to collect ideas about codification of that and the related guidelines? (Maybe after the release is officially announced).
