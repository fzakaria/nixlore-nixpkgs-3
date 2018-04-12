From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add modules to Nginx?
Date: Thu, 12 Apr 2018 21:03:07 +0000
Message-ID: <38868.c380943488@nixpkgs.nixlore.dev>
In-Reply-To: <38868@nixpkgs.nixlore.dev>
References: <38868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38868#issuecomment-380943488
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you replace your overlay with [the last overlay I showed](https://github.com/NixOS/nixpkgs/issues/38868#issuecomment-380941790)?

If you remove this overlay, are you able to use a different overlayed package? (Make sure this specific overlay is at fault)
