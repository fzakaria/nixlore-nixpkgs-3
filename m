From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/users-groups: add shell example
Date: Tue, 08 Mar 2016 20:41:56 +0000
Message-ID: <13765.c193958659@nixpkgs.nixlore.dev>
In-Reply-To: <13765@nixpkgs.nixlore.dev>
References: <13765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13765#issuecomment-193958659
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, this needs some more thought.

We’ve got an enum type, haven’t we? So we could make it an `either (enum [ … ]) str` and define values for shells.
