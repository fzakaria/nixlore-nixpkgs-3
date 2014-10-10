From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: akonadi_folderarchive_agent is not found in kdepim
Date: Fri, 10 Oct 2014 09:09:11 +0000
Message-ID: <4451.c58630835@nixpkgs.nixlore.dev>
In-Reply-To: <4451@nixpkgs.nixlore.dev>
References: <4451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4451#issuecomment-58630835
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange, because `/share/akonadi/agents/folderarchiveagent.desktop` says that the agent is disabled, and according to https://projects.kde.org/projects/kde/kdepim/repository/revisions/9177b5801db76b36bcb7b29c656da63539695945/diff, that agent was removed.

Could you confirm that the bug still occurs with a new user (ie without any config left from the previous version) ?
