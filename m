From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Wed, 02 Mar 2016 20:53:14 +0000
Message-ID: <13452.c191425189@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-191425189
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still not fixed, happened to me right now, worst moment today.

Cannot reproduce on master.

What is the LibreOffice store path you have?

> I think we should care about stability of office suites and tools. It's very important because people often wants to read/modify some files when they're in hurry, and suddenly, **BOOM** - Libreoffice says "you will not edit this today, go away and die painfully" because package maintainer haven't checked it before commiting.

The part about editing is false, this is the part that I did check even 
initially and that doesn't require dialogs to work… Reading definitely
doesn't need dialogs.
