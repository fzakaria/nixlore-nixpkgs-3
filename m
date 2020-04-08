From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet-pam: just provide plugin path for qtbase
Date: Wed, 08 Apr 2020 18:44:52 +0000
Message-ID: <84689.c611126690@nixpkgs.nixlore.dev>
In-Reply-To: <84689@nixpkgs.nixlore.dev>
References: <84689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84689#issuecomment-611126690
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But please add a comment why we're doing this. Someone could easily look at this and be like "well this needs to be updated for wrapQtApp` and break it again because we have no testing.
