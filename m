From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue stats badges on readme.md don't load anymore
Date: Mon, 25 Jul 2016 13:46:46 +0000
Message-ID: <17114.c234957428@nixpkgs.nixlore.dev>
In-Reply-To: <17114@nixpkgs.nixlore.dev>
References: <17114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17114#issuecomment-234957428
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's where we are:
- I've built the data collector
- I have it running on a regular basis to update
- I have the SVG output I want to make (linked above)
- Next is to wire up the data to the SVG output over HTTP

I was planning on (and am currently) hosting it on my own, but I don't mind it running elsewhere. It requires a mysql database.

A couple notes:
- our actual number is 56% merged in the first day.
- I can come up with different data to output, if there are specific ideas.
- @copumpkin mentioned showing a distribution of all the times, I can do this (see the linked gist above) but it'd be much bigger than the widget currently is :)
