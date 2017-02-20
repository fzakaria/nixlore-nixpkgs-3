From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Mon, 20 Feb 2017 16:01:32 +0000
Message-ID: <22571.c281116646@nixpkgs.nixlore.dev>
In-Reply-To: <22571@nixpkgs.nixlore.dev>
References: <22571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571#issuecomment-281116646
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transcribing my comments from IRC:
```
[09:52:05]  <copumpkin>	LnL: anyway, I don't know. I guess it's good that it makes more things work :)
[09:55:35]  <copumpkin>	LnL: maybe add a comment to the hook script discussing (at a high level) when this will work and when it won't, perhaps linking to the PR for people who want more information?
[09:56:22]  <copumpkin>	LnL: issue is just stuff like what johbo says; people are going to try to use it on things, and more often than not, something will import CF
```
