From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl creates duplicate uids
Date: Fri, 05 Aug 2016 00:09:06 +0000
Message-ID: <14148.c237722350@nixpkgs.nixlore.dev>
In-Reply-To: <14148@nixpkgs.nixlore.dev>
References: <14148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14148#issuecomment-237722350
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also happens if you force the uid for 1 user, and dont set the uid at all on another, i need to force the uid on every user to avoid collisions
