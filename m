From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS testing framework does not log stdout
Date: Mon, 16 Oct 2017 18:50:44 +0000
Message-ID: <30478.c336993341@nixpkgs.nixlore.dev>
In-Reply-To: <30478@nixpkgs.nixlore.dev>
References: <30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30478#issuecomment-336993341
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because stderr is for logging :-) That's just the interface here: if you want to process the output of a command, you send it to stdout, otherwise you send it to stderr.
