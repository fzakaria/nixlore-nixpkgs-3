From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build
Date: Thu, 09 Mar 2017 18:27:07 +0000
Message-ID: <23662.c285437103@nixpkgs.nixlore.dev>
In-Reply-To: <23662@nixpkgs.nixlore.dev>
References: <23662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23662#issuecomment-285437103
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now you can build the LibreOffice Still/Fresh from master (or 
fetch the latest Fresh build from Hydra) and see that there is no top
menu and there is a CRITICAL complaint about G_IS_LO_MENU assertion. Or
maybe it is just so for me — please report whether you see the same
problem.

Then you could try to find out what is the oldest version available from
binary cache that has this problem. And maybe bisect which commit 
created the situation.

That would definitely help (I was going to do that in the following days
with whatever rate I have time for).
