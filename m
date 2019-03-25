From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Mon, 25 Mar 2019 17:55:45 +0000
Message-ID: <58209.c476310914@nixpkgs.nixlore.dev>
In-Reply-To: <58209@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#issuecomment-476310914
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good candidate for [NixOS/rfcs#42](https://github.com/NixOS/rfcs/pull/42)

Yes, the rules part is probably too verbose. I wanted to internalize it more, in order to check for naming conflicts with official section names. But I agree, there is no need to go that deep into individual options for that.
Ok, I simplified this somewhat. It no longer references individual options.
