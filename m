From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 17:13:46 +0000
Message-ID: <627.c19499892@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19499892
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it myself: sudo runs with a more limited environment that my normal user account and even root.
Now I have to understand why ...
