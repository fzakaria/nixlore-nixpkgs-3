From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document locale issues
Date: Thu, 24 May 2018 19:47:26 +0000
Message-ID: <6878.c391836867@nixpkgs.nixlore.dev>
In-Reply-To: <6878@nixpkgs.nixlore.dev>
References: <6878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6878#issuecomment-391836867
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: so it's because my rofi (installed via separate channel) uses glibc-2.27, but system uses glibc-2.26

You have to expect problems like that when pulling from multiple channels and depending on system state …
