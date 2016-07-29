From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why can't Linux be built remotely?
Date: Fri, 29 Jul 2016 00:00:15 +0000
Message-ID: <16263.c236059791@nixpkgs.nixlore.dev>
In-Reply-To: <16263@nixpkgs.nixlore.dev>
References: <16263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16263#issuecomment-236059791
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why `big-parallel` exists as a _required_ system feature in the first place. I understand it's for selecting a more powerful host for the build, but I don't think that's really _required_, as Linux kernel can be built on the less powerful machine with a single thread, though taking an enormous amount of time. (Is there a definition of "big" after all?)
