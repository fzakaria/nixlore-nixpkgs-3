From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.1
Date: Tue, 15 Dec 2026 02:21:53 +0000
Message-ID: <601905.c7721019770@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#issuecomment-7721019770
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215022153.GjIBZtOpmcVAFOE4PPmOiz5_Pg3NC2k9UjukQq4jPAI@z>

I've added some other cleanup commits. I recommend reading commit by commit.

Commits after the update commit can be moved to another PR if it makes the review easier. They are not needed for the update.

I've marked the module as not broken on Linux 7.4. It's not released yet, but since 7.4-rc6 works, 7.4 will probably work as well. That prevents another PR just to update that.
