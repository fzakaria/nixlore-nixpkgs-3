From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mktemp from coreutils doesn't work on darwin
Date: Tue, 17 Apr 2018 04:45:11 +0000
Message-ID: <38578.c381839144@nixpkgs.nixlore.dev>
In-Reply-To: <38578@nixpkgs.nixlore.dev>
References: <38578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38578#issuecomment-381839144
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I actually think this is a Nixpkgs issue. It only happens with "coreutils" (we override gnumake all the time). So I wonder if there's something else going on?
