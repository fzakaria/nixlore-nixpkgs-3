From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Thu, 06 Sep 2018 19:02:29 +0000
Message-ID: <45574.c419206357@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-419206357
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you split your commits to make them atomic? That would make them easier to review and rollback if necessary. This would mean having separate commits for:

- the introduction of the enterprise version
- the different updates in versions
- changes to the gitlab module
- other fixes/changes
