From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AccountService reports incorrect info
Date: Tue, 28 Apr 2020 05:16:29 +0000
Message-ID: <84634.c620386147@nixpkgs.nixlore.dev>
In-Reply-To: <84634@nixpkgs.nixlore.dev>
References: <84634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84634#issuecomment-620386147
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the code which determines is_system_account:

https://github.com/freedesktop/accountsservice/blob/34bedecf7da81a8b42382254e3f9a32398c1ca5d/src/user-classify.c#L147-L168
