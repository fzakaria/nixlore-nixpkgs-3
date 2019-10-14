From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Mon, 14 Oct 2019 09:00:49 +0000
Message-ID: <69559.c541563947@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541563947
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, unsetting `GTK_EXE_PREFIX` makes my printers appear in the dialog again as well! :tada: This seems to be the best solution so far.

I'm sorry but I'm currently not able to build my complete system from master to test your specific commit (however, I cannot see why it would not work).
