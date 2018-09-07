From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How would I go about packaging the unfree projects?
Date: Fri, 07 Sep 2018 15:33:58 +0000
Message-ID: <46322.c419477954@nixpkgs.nixlore.dev>
In-Reply-To: <46322@nixpkgs.nixlore.dev>
References: <46322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46322#issuecomment-419477954
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend to search for `requireFile` in Nixpkgs; for example it is used for `oraclejdk`. It is specifically for the case when you want to ask the user to download the source manually because of unclear legal status of direct links.
