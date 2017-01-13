From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: search for config in correct system directory
Date: Fri, 13 Jan 2017 11:02:55 +0000
Message-ID: <21839.c272417647@nixpkgs.nixlore.dev>
In-Reply-To: <21839@nixpkgs.nixlore.dev>
References: <21839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21839#issuecomment-272417647
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not used to the syntax, but `unix !darwin`, would that work then?

No, it is a simple list of strings and ! is not an operator for list 
subtraction.
