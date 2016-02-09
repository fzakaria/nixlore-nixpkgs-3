From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Tue, 09 Feb 2016 23:27:51 +0000
Message-ID: <12895.c182132391@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-182132391
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is moving to 4.9 less controversial than 5?
On Tue, Feb 9, 2016 at 18:26 Robin Gloster notifications@github.com wrote:

> Ok sounds like I'll take the gcc bump out again.
> 
> Regarding GCC 4.8:
> 
> Since GCC 4.9, -fstack-protector-strong, an improved version of
> -fstack-protector is introduced, which covers all the more paranoid
> conditions that might lead to a stack overflow but not trade performance
> like -fstack-protector-all, thus it becomes default.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-182131883.
