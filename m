From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPU hang with Intel graphics card and Chromium
Date: Sat, 23 Jul 2016 10:35:12 +0000
Message-ID: <5272.c234711555@nixpkgs.nixlore.dev>
In-Reply-To: <5272@nixpkgs.nixlore.dev>
References: <5272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5272#issuecomment-234711555
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch It still happens to me in the NixOS stable branch. I have to run Chromium with `--disable-gpu`, otherwise I will experience GPU hangs sooner or later. This means that currently I cannot open any WebGL page in Chromium.
