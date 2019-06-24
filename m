From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Mon, 24 Jun 2019 00:29:34 +0000
Message-ID: <63622.c504802237@nixpkgs.nixlore.dev>
In-Reply-To: <63622@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#issuecomment-504802237
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be awesome if the mysql module actually did something similar to what you did manually? Cough, cough...

That would be great, but possibly not as useful as one might guess. I notice that most applications these days are pretty good at being database aware because they use some form of the migration concept. Often times an application knows whether it has a table structure or not and will create it if not. Exceptions I've worked on recently, where the application is unable to determine whether it should create a database structure or not... `zabbix` and `mediawiki`. I can list about ~6 other services I have worked on recently that **were** database aware enough to create their own table structure.
 
> By the way, I ripped out ZM some time ago, so I'm not able to test it, but maybe a nixos test for this would be good?

Complete hijack to this PR, but what did you replace it with? I have a video camera I'm about to install and looking for opinions :smile: 
@JohnAZoidberg this puts testing solely on you! Comments added as requested.
