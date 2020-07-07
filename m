From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cataclysmDDA: add modding interface
Date: Tue, 07 Jul 2020 16:42:37 +0000
Message-ID: <84873.c654986288@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873#issuecomment-654986288
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My best guess is the trail left by the python framework:

In the `launguage-framework/index.xml` it includes the python section like
https://github.com/NixOS/nixpkgs/blob/70450f1d5ec8d4f7a925d100f69b0176d22d08fd/doc/languages-frameworks/index.xml#L26

my intuition tells me pandoc converts the section into a file name like this?

In that same directory, the actual file is named `python.section.md`
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md

I'm not sure that will be helpful, but it's the best can intuit at the moment.
