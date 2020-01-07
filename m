From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sman: init at 0.2.0
Date: Tue, 07 Jan 2020 03:04:30 +0000
Message-ID: <76668.c571412458@nixpkgs.nixlore.dev>
In-Reply-To: <76668@nixpkgs.nixlore.dev>
References: <76668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76668#issuecomment-571412458
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I probably just don't have the `grep (3p)` man page installed.

I played around with some other ones and noticed something that seems wrong:
![image](https://user-images.githubusercontent.com/4804/71865324-413ebb00-30b7-11ea-84ab-c62676ae57fb.png)
It looks like it assumes whatever is after the first period is the section.
