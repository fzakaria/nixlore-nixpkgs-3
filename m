From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: 3.9.73 -> 3.10.10
Date: Tue, 26 Jun 2018 13:37:23 +0000
Message-ID: <42418.c400311460@nixpkgs.nixlore.dev>
In-Reply-To: <42418@nixpkgs.nixlore.dev>
References: <42418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42418#issuecomment-400311460
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg No, but Repology, the main source of information for nixpkgs-update, has a [system for dealing with this](https://github.com/repology/repology-rules). Unfortunately, it looks like xcircuit does not have a system for indicating if a release is development just by looking at the version number, so it would require constant updates to the repology-rules to avoid issues.
