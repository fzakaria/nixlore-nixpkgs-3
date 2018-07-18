From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.8 -> 3.2.9
Date: Wed, 18 Jul 2018 15:46:06 +0000
Message-ID: <43690.c405978695@nixpkgs.nixlore.dev>
In-Reply-To: <43690@nixpkgs.nixlore.dev>
References: <43690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43690#issuecomment-405978695
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give it a try, the failing error message indicates the problem was with master not this branch, so trying again can't hurt in case it has been fixed there.

However specific to today: there was a bit of an issue with too little memory allocated for the evaluator, which should be fixed now.
