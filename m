From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL should not take over "man passwd"
Date: Tue, 14 Apr 2020 18:53:27 +0000
Message-ID: <69443.c613619929@nixpkgs.nixlore.dev>
In-Reply-To: <69443@nixpkgs.nixlore.dev>
References: <69443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69443#issuecomment-613619929
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That, or it was fixed at master and hadn't reached a release branch yet (and I didn't yet know how to check master).

Looks like this was fixed in 92b96ce63fa8752d0487edbe026a37ff765b33b3.

I can no longer reproduce this problem.
