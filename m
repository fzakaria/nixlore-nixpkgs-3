From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Use wrapGAppsHook always when on GTK
Date: Tue, 14 Feb 2017 19:02:29 +0000
Message-ID: <19731.c279802052@nixpkgs.nixlore.dev>
In-Reply-To: <19731@nixpkgs.nixlore.dev>
References: <19731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19731#issuecomment-279802052
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the impression that this patch triggers a lot of warning messages in the terminal:

Could we alter the hook so it doesn't point GTK to non-existent directories?
