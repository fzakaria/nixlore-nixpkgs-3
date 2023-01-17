From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Tue, 17 Jan 2023 02:25:09 +0000
Message-ID: <23912.c1384757884@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-1384757884
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now an option for this:
```
boot.tmpOnTmpfsSize = "5%"
```
