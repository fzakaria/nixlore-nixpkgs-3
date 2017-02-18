From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add a function to filter sources by regular expressions.
Date: Sat, 18 Feb 2017 15:51:07 +0000
Message-ID: <22912.c280853914@nixpkgs.nixlore.dev>
In-Reply-To: <22912@nixpkgs.nixlore.dev>
References: <22912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22912#issuecomment-280853914
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did put parenthesis around the individual regexes so that the | from users didn't clash. Although I agree that speed isn't a big priority now.
