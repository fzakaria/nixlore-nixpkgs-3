From: "mmerickel" <mmerickel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Mon, 17 Mar 2014 23:58:51 +0000
Message-ID: <1960.c37885859@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-37885859
X-GitHub-Login: mmerickel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not interested in contributing docs at the moment as I'm still happily attempting to read them (thanks mostly to @iElectric) but I do have a lot of experience fighting with these Markdown languages and feel your pain. I just wanted to mention a couple points. Sphinx is ubiquitous in the Python community, used for all of the Python core documentation and almost every open source project I've seen. Pyramid itself, which I contribute, has over 700 pages of Sphinx docs that have been rendered to a published book as well as PDFs, ePubs and HTML. Finally, and most importantly to me, is that Sphinx is much more powerful than Markdown and is not nearly as coupled to the HTML representation. There are multiple contexts which can be an issue (which my editor, vim, helps me with) but it does not suffer from problems such as placing code examples in lists. Anyway excuse me, I just wanted to chime in since I use Sphinx all the time but can't stand a lot of the new projects these days using Markdown. :-)
